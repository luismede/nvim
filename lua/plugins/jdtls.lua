return {
  "mfussenegger/nvim-jdtls",
  opts = function(_, opts)
    local mason_registry = require("mason-registry")
    local jdtls_pkg = mason_registry.get_package("jdtls")
    local jdtls_path = jdtls_pkg:get_install_path()
    local lombok_path = jdtls_path .. "/lombok.jar"

    opts.cmd_extra_args = opts.cmd_extra_args or {}
    table.insert(opts.cmd_extra_args, "-javaagent:" .. lombok_path)

    return opts
  end,
}
