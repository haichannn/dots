-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

---@type LazySpec
return {
  "AstroNvim/astrocommunity",

  -- AI autocomplete
  { import = "astrocommunity.completion.copilot-lua-cmp" },

  -- Media
  { import = "astrocommunity.media.codesnap-nvim" },

  -- Languages
  { import = "astrocommunity.pack.lua" },
  { import = "astrocommunity.pack.docker" },
  { import = "astrocommunity.pack.yaml" },
  { import = "astrocommunity.pack.markdown" },

  -- Markdown
  { import = "astrocommunity.markdown-and-latex.markview-nvim" },

  -- Lsp
  { import = "astrocommunity.lsp.lsp-lens-nvim" },
  { import = "astrocommunity.lsp.lsp-signature-nvim" },

  -- Themes
  -- { import = "astrocommunity.colorscheme.catppuccin" },
  { import = "astrocommunity.colorscheme.onedarkpro-nvim" },
  { import = "astrocommunity.colorscheme.gruvbox-nvim" },
  { import = "astrocommunity.colorscheme.tokyonight-nvim" },
  { import = "astrocommunity.colorscheme.nordic-nvim" },

  -- Tools
  { import = "astrocommunity.file-explorer.yazi-nvim" },
  { import = "astrocommunity.docker.lazydocker" },
  { import = "astrocommunity.test.neotest" },

  -- Workflow
  -- { import = "astrocommunity.workflow.hardtime-nvim" },

  -- Other
  { import = "astrocommunity.color.transparent-nvim" },
  { import = "astrocommunity.recipes.heirline-nvchad-statusline" },
  { import = "astrocommunity.recipes.heirline-vscode-winbar" },
  { import = "astrocommunity.recipes.astrolsp-no-insert-inlay-hints" },
  { import = "astrocommunity.recipes.vscode-icons" },
  { import = "astrocommunity.motion.mini-surround"}
}
