import { execFileSync } from "node:child_process";
import { appendFileSync, readFileSync, writeFileSync } from "node:fs";
import { analyzeCommits } from "@semantic-release/commit-analyzer";
import { generateNotes } from "@semantic-release/release-notes-generator";
import semver from "semver";

const rules = { preset: "conventionalcommits" };

export async function plan(commits, previousTag, repositoryUrl) {
  const context = {
    commits,
    cwd: process.cwd(),
    logger: { log() {} },
    options: { repositoryUrl },
    lastRelease: { gitTag: previousTag },
  };
  const type = await analyzeCommits(rules, context);
  if (!type) return null;

  const version = previousTag ? semver.inc(previousTag, type) : "0.1.0";
  const gitTag = `v${version}`;
  const notes = await generateNotes(rules, {
    ...context,
    nextRelease: { gitTag, version },
  });
  return { version, gitTag, notes };
}

function git(...args) {
  return execFileSync("git", args, { encoding: "utf8" });
}

if (import.meta.main) {
  const { GITHUB_OUTPUT, GITHUB_STEP_SUMMARY, GITHUB_SERVER_URL, GITHUB_REPOSITORY } = process.env;
  const previousTag = git("tag", "--merged", "HEAD", "--sort=-version:refname")
    .split("\n").find(tag => /^v\d+\.\d+\.\d+$/.test(tag) && semver.valid(tag));
  const range = previousTag ? `${previousTag}..HEAD` : "HEAD";
  const fields = git("log", "-z", "--format=%H%x00%B", range).split("\0");
  const commits = [];
  for (let i = 0; i < fields.length - 1; i += 2) {
    commits.push({ hash: fields[i], message: fields[i + 1] });
  }

  const release = await plan(commits, previousTag, `${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}`);
  if (release) {
    const manifest = readFileSync("package.blood", "utf8");
    const versioned = manifest.replace(/^Package \{\n/, `Package {\n    version: "${release.version}"\n`);
    if (versioned === manifest || /^\s*version:/m.test(manifest)) {
      throw new Error("Expected an unversioned package.blood for the release build");
    }
    writeFileSync("package.blood", versioned);
    writeFileSync("notes.md", release.notes);
    appendFileSync(GITHUB_OUTPUT, `tag=${release.gitTag}\n`);
    appendFileSync(GITHUB_STEP_SUMMARY, release.notes);
  } else {
    appendFileSync(GITHUB_STEP_SUMMARY, "No release needed.\n");
  }
}
