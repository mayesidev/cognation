import assert from "node:assert/strict";
import test from "node:test";
import { plan } from "./plan.mjs";

function preview(message, previousTag) {
  return plan([{ hash: "abcd1234", message }], previousTag, "https://github.com/mayesidev/cognation");
}

for (const [message, expected, section] of [
  ["feat(cli): convert GEDCOM", "v0.2.0", "Features"],
  ["fix: validate ZIP entries", "v0.1.1", "Bug Fixes"],
  ["perf: parse faster", "v0.1.1", "Performance Improvements"],
  ["feat!: remove a flag", "v1.0.0", "BREAKING CHANGES"],
  ["refactor: change output\n\nBREAKING CHANGE: rename a field", "v1.0.0", "BREAKING CHANGES"],
]) {
  test(message, async () => {
    const { gitTag, notes } = await preview(message, "v0.1.0");
    assert.equal(gitTag, expected);
    assert.ok(notes.includes(section));
    assert.ok(notes.includes(message.split(": ").at(-1)));
  });
}

for (const message of ["feat: validate GEDCOM", "fix: read names", "feat!: change output"]) {
  test(`first release starts at v0.1.0 for ${message}`, async () => {
    assert.equal((await preview(message)).gitTag, "v0.1.0");
  });
}

for (const type of ["docs", "ci", "chore", "test"]) {
  test(`${type} alone skips publication`, async () => {
    assert.equal(await preview(`${type}: update examples`, "v0.1.0"), null);
  });
}
