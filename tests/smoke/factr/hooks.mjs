import assert from "node:assert/strict";

/** @param {import("factorio-factr").AfterHookContext} ctx */
export async function after(ctx) {
  if (!ctx.result.ran) return;

  assert.ok(ctx.readStdout()?.includes("FACTR smoke stdout"), "Missing stdout marker");
  assert.ok((await ctx.readLog()).includes("FACTR smoke logfile"), "Missing logfile marker");
  assert.equal(await ctx.readScriptOutput("factr-smoke.txt"), "FACTR smoke script output");
}
