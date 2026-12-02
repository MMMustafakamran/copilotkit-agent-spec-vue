import { type PageActionHandler } from '../core/types';
import { runStandardAction } from '../core/actions';

/** Quickstart: the doc's own server.ts (BuiltInAgent) and App.vue; ✅ with a minor note (FINDINGS.md #1). */
export const runVueQuickstartAction: PageActionHandler = async (page, config, root, ctx) => {
  await runStandardAction(page, config, root, ctx);
};
