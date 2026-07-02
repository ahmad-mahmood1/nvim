local PINNED_ESLINT_LSP_VERSION = "4.8.0"

local function ensure_pinned_eslint_lsp()
  local ok, mr = pcall(require, "mason-registry")
  if not ok then
    return
  end

  mr.refresh(function()
    local pkg = mr.get_package("eslint-lsp")
    if not pkg:is_installed() then
      pkg:install({ version = PINNED_ESLINT_LSP_VERSION })
      return
    end

    local receipt = pkg:get_receipt()
    if receipt and receipt.install_options and receipt.install_options.version ~= PINNED_ESLINT_LSP_VERSION then
      pkg:install({ version = PINNED_ESLINT_LSP_VERSION, force = true })
    end
  end)
end

return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "eslint-lsp",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    init = function()
      vim.schedule(ensure_pinned_eslint_lsp)
    end,
    opts = {
      servers = {
        eslint = {
          settings = {
            workingDirectories = { mode = "auto" },
          },
        },
      },
    },
  },
}
