import { createApp } from "./app.ts";
import { loadConfig } from "./config/env.ts";
import { buildDependencies } from "./di.ts";

const config = loadConfig(); // bad settings stop the boot here
const deps = buildDependencies(config);
const app = createApp(deps);

// the only file that opens a port
app.listen(config.PORT, (error) => {
  if (error) throw error; // e.g. the port is already taken
  deps.logger.info(
    { port: config.PORT, env: config.NODE_ENV },
    "Server started",
  );
});
