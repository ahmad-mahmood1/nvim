local monorepo_root_markers = {
  ".prettierrc",
  "pnpm-workspace.yaml",
  "package.json",
}

local function monorepo_root(dirname)
  if not dirname or dirname == "" then
    return nil
  end
  return vim.fs.root(dirname, monorepo_root_markers)
end

return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        prettier = {
          command = function(_, ctx)
            local root = monorepo_root(ctx.dirname)
            if root then
              local local_bin = root .. "/node_modules/.bin/prettier"
              if vim.fn.executable(local_bin) == 1 then
                return local_bin
              end
            end
            return "prettier"
          end,
          cwd = function(_, ctx)
            return monorepo_root(ctx.dirname)
          end,
        },
      },
    },
  },
}
