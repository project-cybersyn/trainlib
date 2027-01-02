/** @param {import("factorio-factr").AfterHookContext} ctx */
export async function after(ctx) {
  return ctx.toFUnitTests();
}
