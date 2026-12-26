

local jdtls = require("jdtls")
local home = vim.fn.expand("~")
local jdtls_path = home .. "/.local/opt/jdtls"

local launcher = vim.fn.glob(
    jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar"
)

if launcher == "" then
    vim.notify("JDTLS launcher not found", vim.log.levels.ERROR)
    return
end

local root_dir = jdtls.setup.find_root({
    ".git",
    "mvnw",
    "gradlew",
    "pom.xml",
    "build.gradle",
    "build.gradle.kts",
})

if not root_dir then
    vim.notify("JDTLS: No Java project root found", vim.log.levels.WARN)
    return
end

local workspace_dir = vim.fn.stdpath("data")
    .. "/jdtls-workspaces/"
    .. vim.fn.sha256(root_dir)

local config = {
    cmd = {
        "java",
        "-Declipse.application=org.eclipse.jdt.ls.core.id1",
        "-Dosgi.bundles.defaultStartLevel=4",
        "-Declipse.product=org.eclipse.jdt.ls.core.product",
        "-Dlog.protocol=true",
        "-Dlog.level=ALL",
        "-Xms100m",
        "-Xmx1G",
        "--add-modules=ALL-SYSTEM",
        "--add-opens", "java.base/java.util=ALL-UNNAMED",
        "--add-opens", "java.base/java.lang=ALL-UNNAMED",
        "-jar", launcher,
        "-configuration", jdtls_path .. "/config_linux",
        "-data", workspace_dir,
    },

    root_dir = root_dir,
    capabilities = require("cmp_nvim_lsp").default_capabilities(),

    settings = {
        java = {
            configuration = {
                updateBuildConfiguration = "interactive",
            },
            maven = {
                downloadSources = true,
            },
            referencesCodeLens = {
                enabled = true,
            },
            implementationsCodeLens = {
                enabled = true,
            },
        },
    },
}

jdtls.start_or_attach(config)
