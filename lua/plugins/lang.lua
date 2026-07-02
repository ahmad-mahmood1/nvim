local fs, fn, uv = vim.fs, vim.fn, vim.uv

local function get_angular_core_version(root_dir)
  local package_json = fs.joinpath(root_dir, "package.json")
  if not uv.fs_stat(package_json) then
    return ""
  end
  local ok, f = pcall(io.open, package_json, "r")
  if not ok or not f then
    return ""
  end
  local json = vim.json.decode(f:read("*a")) or {}
  f:close()
  local version = (json.dependencies or {})["@angular/core"] or ""
  return version:match("%d+%.%d+%.%d+") or ""
end

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      servers = {
        vtsls = {
          settings = {
            vtsls = { autoUseWorkspaceTsdk = true },
            typescript = {
              preferences = { includePackageJsonAutoImports = "on" },
              tsserver = { maxTsServerMemory = 4096 },
            },
          },
        },
        angularls = {
          filetypes = { "typescript", "html", "htmlangular" },
          root_dir = require("lspconfig.util").root_pattern(
            "angular.json",
            "nx.json"
          ),
          on_new_config = function(new_config, root_dir)
            local mason_modules = fn.stdpath("data") .. "/mason/packages/angular-language-server/node_modules"
            local project_modules = root_dir .. "/node_modules"
            local probe = project_modules .. "," .. mason_modules .. "/@angular/language-server/node_modules"
            new_config.cmd = {
              "ngserver",
              "--stdio",
              "--tsProbeLocations",
              probe,
              "--ngProbeLocations",
              probe,
              "--angularCoreVersion",
              get_angular_core_version(root_dir),
            }
          end,
        },
      },
    },
  },
}
