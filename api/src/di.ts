import type { AppDeps } from "./app.ts";
import type { Config } from "./config/env.ts";
import { createLogger } from "./shared/logger.ts";

// the composition root: builds every object once
// and hands each one what it needs
export function buildDependencies(config: Config): AppDeps {
  const logger = createLogger(config);

  // repositories: the ONE place that picks an implementation
  // services: each gets its repositories through its constructor
  // controllers: each gets its service

  return { logger };
}
