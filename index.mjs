import { createRequire } from "node:module";
import { definePluginEntry } from "openclaw/plugin-sdk/plugin-entry";

const require = createRequire(import.meta.url);

function loadNativeAddon() {
  const key = `${process.platform}-${process.arch}`;
  return require(`./native/prebuilds/${key}/hello.node`);
}

export default definePluginEntry({
  id: "native-hello",
  name: "Native Hello",
  description: "Loads a compiled .node addon and logs a message on startup",
  register(api) {
    api.logger.info("native-hello: loading compiled .node addon...");
    const native = loadNativeAddon();
    api.logger.info(`native-hello: ${native.greet()}`);
  },
});
