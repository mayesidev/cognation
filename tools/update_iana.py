"""Regenerate offline membership tests from the IANA registries."""

import itertools
import re
import string
import urllib.request
import xml.etree.ElementTree as ET
from collections import defaultdict
from pathlib import Path


def fetch(name):
    with urllib.request.urlopen("https://www.iana.org/assignments/" + name, timeout=30) as source:
        return source.read().decode("utf-8")


def records(name):
    for record in fetch(f"{name}/{name}").split("%%")[1:]:
        if not record.strip():
            continue
        yield dict(re.findall(r"^(\w+): (.+)$", record.lower(), re.MULTILINE))


def expand(subtag):
    if ".." not in subtag:
        yield subtag
        return
    start, end = subtag.split("..")
    prefix = next(i for i in range(len(start)) if start[i] != end[i])
    for suffix in itertools.product(string.ascii_lowercase, repeat=len(start) - prefix):
        code = start[:prefix] + "".join(suffix)
        if start <= code <= end:
            yield code


def index():
    groups = defaultdict(set)
    for item in records("language-subtag-registry"):
        kind = item["type"]
        if kind == "redundant":
            continue
        if kind == "grandfathered":
            groups[kind].add(item["tag"])
            continue
        for code in expand(item["subtag"]):
            if kind == "language":
                groups[f"language:{code[0]}"].add(code)
            elif kind == "extlang":
                groups[f'extlang:{item["prefix"]}'].add(code)
            else:
                groups[kind].add(code)
    for item in records("language-tag-extensions-registry"):
        groups["singleton"].add(item["identifier"])
    types = ET.fromstring(fetch("media-types/media-types.xml"))
    for registry in types.findall("{*}registry"):
        kind = registry.attrib["id"]
        for item in registry.findall("{*}record"):
            subtype = item.findtext("{*}name").split()[0].lower()
            groups["media"].add(kind)
            groups[f"{kind}:{len(subtype)}"].add(subtype)
    required = {"language", "extlang", "script", "region", "variant", "grandfathered", "singleton", "media"}
    missing = required - {key.partition(":")[0] for key in groups}
    if missing:
        raise ValueError(f"Missing IANA registry groups: {', '.join(sorted(missing))}")
    return groups


def generate():
    groups = index()
    yield "namespace cognation\n"
    yield "// IANA language subtags, extension singletons and media types. Regenerate with tools/update_iana.py."
    yield "priv fn registered(group: str, token: str) -> bool {"
    yield '    if token.is_empty() || token.contains(" ") { return false }'
    yield '    let needle = " $token "'
    yield "    match group {"
    for key, values in sorted(groups.items()):
        if not re.fullmatch(r"[a-z0-9:-]+", key) or not all(
            re.fullmatch(r"[a-z0-9!#&^_+.-]+", value) for value in values
        ):
            raise ValueError(f"Unexpected registry token in {key}")
        yield f'        "{key}" => " {" ".join(sorted(values))} ".contains(needle),'
    yield "        _ => false"
    yield "    }"
    yield "}"


if __name__ == "__main__":
    output = Path(__file__).resolve().parents[1] / "gedcom" / "iana.blood"
    output.write_text("\n".join(generate()) + "\n", encoding="utf-8")
