
local jdtls = require("jdtls")

-- Path to java-debug plugin JAR
local home = os.getenv("HOME")
local jdtls_path = "/opt/homebrew/opt/jdtls"
local bundles = {
  vim.fn.glob(
    home .. "/dev/Bin/java-debug/com.microsoft.java.debug.plugin/target/com.microsoft.java.debug.plugin-0.53.2.jar"
  ),
}

local config = {
  cmd = {
    "java",
    "-Declipse.application=org.eclipse.jdt.ls.core.id1",
    "-Dosgi.bundles.defaultStartLevel=4",
    "-Declipse.product=org.eclipse.jdt.ls.core.product",
    "-Dlog.protocol=true",
    "-Dlog.level=ALL",
    "-Xms1g",
    "--add-modules=ALL-SYSTEM",
    "--add-opens", "java.base/java.util=ALL-UNNAMED",
    "--add-opens", "java.base/java.lang=ALL-UNNAMED",
    "-jar", jdtls_path .. "/libexec/plugins/org.eclipse.equinox.launcher_1.7.0.v20250519-0528.jar",
    "-configuration", jdtls_path .. "/libexec/config_mac",
    "-data", home .. "/workspace",
  },
  root_dir = require("jdtls.setup").find_root({".git", "mvnw", "gradlew"}),
  init_options = {
    bundles = bundles,
  },
}

vim.g.jdtls_active = true
jdtls.start_or_attach(config)
