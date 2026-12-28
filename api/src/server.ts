import { createApp } from "./app.ts";
import { loadConfig } from "./config/env.ts";
import { createLogger } from "./shared/logger.ts";

// the composition root: the one place that builds everything and wires it together
const config = loadConfig(); // bad settings stop the boot here
const logger = createLogger(config);
const app = createApp({ logger });

// the only file that opens a port
app.listen(config.PORT, (error) => {
  if (error) throw error; // e.g. the port is already taken
  logger.info({ port: config.PORT, env: config.NODE_ENV }, "Server started");
});
