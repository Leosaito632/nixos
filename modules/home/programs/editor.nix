{
  pkgs,
  inputs,
  config,
  ...
}:
let
  default-extensions = with pkgs.vscode-extensions; [
    bierner.github-markdown-preview
    tomoki1207.pdf
  ];
in
{
  imports = [
    inputs.nix4nvchad.homeManagerModules.default
  ];

  programs.zed-editor = {
    enable = true;
    extensions = [
      "nix"
      "catppuccin-icons"
    ];
    userSettings = {
      theme = {
        mode = "system";
        light = "Gruvbox Light";
        dark = "Gruvbox Dark";
      };
      icon_theme = "Catppuccin Frappé";
    };
  };

  programs.vscode = {
    enable = true;
    profiles = {
      python = {
        extensions =
          with pkgs.vscode-extensions;
          [
            ms-python.python
            ms-pyright.pyright
            ms-toolsai.jupyter
            google.colab
          ]
          ++ default-extensions;
      };
      default = {
        extensions = default-extensions;
      };
      rust = {
        extensions =
          with pkgs.vscode-extensions;
          [
            rust-lang.rust-analyzer
          ]
          ++ default-extensions;
      };
    };
  };

  programs.nvchad = {
    enable = true;
    chadrcConfig = ''
      local M = {}
      M.base46 = {
        theme = "gruvbox",
      }
      return M
    '';
    extraConfig = ''
        local autocmd = vim.api.nvim_create_autocmd
        autocmd("BufEnter", {
           callback = function()
              if vim.api.nvim_buf_get_option(0, "buftype") ~= "terminal" then
                 vim.cmd "lcd %:p:h"
              end
           end,
        })
        require("nvim-treesitter").install { "python", "lua", "vim", "vimdoc", "nix", "rust" }

        -- MARKDOWN
        -- Função para alternar checkbox
        local function toggle_checkbox()
          local line = vim.api.nvim_get_current_line()
          local new_line = ""

          if line:match("^%s*-%s%[ %]") then
            new_line = line:gsub("-%s%[ %]", "- [x]", 1)
          elseif line:match("^%s*-%s%[x%]") then new_line = line:gsub("-%s%[x%]", "- [ ]", 1)
          else
            -- Se não tem checkbox, adiciona um no começo
            new_line = "- [ ] " .. line
          end

          vim.api.nvim_set_current_line(new_line)
        end

        -- Cria o atalho (apenas para arquivos markdown)
        vim.api.nvim_create_autocmd("FileType", {
          pattern = "markdown",
          callback = function()
            -- Mapeia <Leader>c para Check
            vim.keymap.set("n", "<leader>c", toggle_checkbox, { buffer = true, desc = "Toggle Checkbox" })
          end,
        })
      -- Autosave em markdown
        vim.api.nvim_create_autocmd({ "TextChanged", "InsertLeave" }, {
          pattern = "*.md",
          callback = function()
            -- Salva silenciosamente se houver mudanças
            if vim.bo.modified then
              vim.cmd("silent write")
            end
          end,
        })
    '';
    extraPlugins = ''
      return {
        {
          "neovim/nvim-lspconfig",
          config = function()
            require "configs.lspconfig"

            local flake = '(builtins.getFlake "${config.home.homeDirectory}/.dotfiles")'
            local nixos = flake .. ".nixosConfigurations." .. vim.uv.os_gethostname()
            vim.lsp.config("nixd", {
              settings = {
                nixd = {
                  nixpkgs = { expr = "import " .. flake .. ".inputs.nixpkgs { }" },
                  options = {
                    nixos = { expr = nixos .. ".options" },
                    ["home-manager"] = {
                      expr = nixos .. ".options.home-manager.users.type.getSubOptions []",
                    },
                  },
                },
              },
            })

            vim.lsp.config("rust_analyzer", {
              settings = {
                ['rust-analyzer'] = {
                  diagnostics = {
                    enable = true;
                  }
                }
              }
            })
            vim.lsp.enable { "nixd", "pyright", "rust_analyzer" }
          end,
        },
        {
          "stevearc/conform.nvim",
          event = { "BufWritePre" },
          cmd = { "ConformInfo" },
          opts = {
            formatters_by_ft = {
              lua = { "stylua" },
              python = { "black" },
              javascript = { "prettier" },
              typescript = { "prettier" },
              javascriptreact = { "prettier" },
              typescriptreact = { "prettier" },
              html = { "prettier" },
              css = { "prettier" },
              json = { "prettier" },
              jsonc = { "prettier" },
              nix = { "nixfmt" },
              sh = { "shfmt" },
              bash = { "shfmt" },
              rust = { "rustfmt" }
            },
            format_on_save = {
              timeout_ms = 500,
              lsp_fallback = true,
            },
          },
        },
        {
          "MeanderingProgrammer/render-markdown.nvim",
          dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
          ---@module 'render-markdown'
          ---@type render.md.UserConfig
          ft = { 'markdown'},
          opts = {
            -- code = {
            --   sign = false,
            --   width = "block",
            --   right_pad = 1,
            -- },
          },
        },
        {
          "f-person/git-blame.nvim",
          -- load the plugin at startup
          event = "VeryLazy",
          -- Because of the keys part, you will be lazy loading this plugin.
          -- The plugin will only load once one of the keys is used.
          -- If you want to load the plugin at startup, add something like event = "VeryLazy",
          -- or lazy = false. One of both options will work.
          opts = {
              -- your configuration comes here
              -- for example
              enabled = true,  -- if you want to enable the plugin
              message_template = " <summary> • <date> • <author> • <<sha>>", -- template for the blame message, check the Message template section for more options
              date_format = "%m-%d-%Y %H:%M:%S", -- template for the date, check Date format section for more options
              virtual_text_column = 1,  -- virtual text start column, check Start virtual text at column section for more options
          },
        },
      }
    '';
  };

}
