{pkgs, ...}: {
  programs.nvf = {
    enable = true;

    settings = {
      vim = {
        lsp = {
          enable = true;
          null-ls.enable = true;
        };
        vimAlias = true;

        # Theming
        theme = {
          enable = true;
          name = "gruvbox";
          style = "dark";
        };

        # Language support
        languages = {
          enableTreesitter = true;
          enableDAP = true; # debug adapter
          enableFormat = true; # formatting

          nix.enable = true;
          ts = {
            enable = true;
            format.enable = true;
            lsp.enable = true;
            treesitter.enable = true;
          };
          rust.enable = true;
          python.enable = true;
          go.enable = true;
          markdown.enable = true;
          terraform.enable = true;
          hcl.enable = true;
        };

        # Plugins
        git = {
          enable = true;
          gitsigns = {
            enable = true;
            codeActions.enable = true; # LSP code actions for git
          };

          # Optional: Add Neogit for a Magit-like experience
          neogit.enable = true; # Interactive git interface
        };
        projects.project-nvim = {
          enable = true;
          patterns = [
            ".git"
            "package.json"
            "Cargo.toml"
            "go.mod"
          ];
        };
        telescope.enable = true;
        autocomplete.nvim-cmp.enable = true;
        filetree.neo-tree.enable = true;
        # debugger
        debugger.nvim-dap = {
          enable = true;
          ui.enable = true;
          sources = {
            typescript-debugger = ''
              local dap = require('dap')

              -- Step 1: Configure the debug adapter
              -- This tells nvim-dap how to launch the debug server
              dap.adapters['pwa-node'] = {
                type = 'server',
                host = 'localhost',
                port = "''${port}",
                executable = {
                  command = '${pkgs.vscode-js-debug}/bin/js-debug',
                  args = { "''${port}" },
                }
              }

              -- Step 2: Configure debug sessions for TypeScript/JavaScript
              local js_filetypes = { "typescript", "javascript", "typescriptreact", "javascriptreact" }

              for _, language in ipairs(js_filetypes) do
                dap.configurations[language] = {
                  -- Configuration 1: Launch TypeScript directly with tsx (recommended)
                  {
                    type = "pwa-node",
                    request = "launch",
                    name = "Debug TypeScript (tsx)",
                    runtimeExecutable = "${pkgs.tsx}/bin/tsx",
                    program = "''${file}",
                    cwd = "''${workspaceFolder}",
                    console = "integratedTerminal",
                    skipFiles = { "<node_internals>/**", "node_modules/**" },
                  },
                  -- Configuration 2: Launch with ts-node
                  {
                    type = "pwa-node",
                    request = "launch",
                    name = "Debug TypeScript (ts-node)",
                    program = "''${file}",
                    cwd = "''${workspaceFolder}",
                    runtimeArgs = { "-r", "ts-node/register" },
                    sourceMaps = true,
                    resolveSourceMapLocations = {
                      "''${workspaceFolder}/**",
                      "!**/node_modules/**"
                    },
                    console = "integratedTerminal",
                    skipFiles = { "<node_internals>/**" },
                  },
                  -- Configuration 3: Launch compiled JavaScript
                  {
                    type = "pwa-node",
                    request = "launch",
                    name = "Debug JavaScript",
                    program = "''${file}",
                    cwd = "''${workspaceFolder}",
                    sourceMaps = true,
                    outFiles = { "''${workspaceFolder}/**/*.js" },
                    console = "integratedTerminal",
                  },
                  -- Configuration 3: Attach to running Node process
                  {
                    type = "pwa-node",
                    request = "attach",
                    name = "Attach to Node Process",
                    processId = require('dap.utils').pick_process,
                    cwd = "''${workspaceFolder}",
                  },
                }
              end
            '';
          };
        };
        tabline.nvimBufferline.enable = true;
        statusline.lualine.enable = true;
        visuals.indent-blankline.enable = true;
        binds.whichKey.enable = true;
        utility = {
          motion.leap.enable = true;
          surround.enable = true;
          undotree.enable = true;
          yazi-nvim = {
            enable = true;
            mappings = {
              openYazi = "<leader>e";
              openYaziDir = "<leader>E"; # open in working dir
              yaziToggle = "<leader>-"; # resume last session
            };
            setupOpts = {
              open_for_directories = true; # replace netrw for opening directories
            };
          };
        };
        #ui = {
        #  noice.enable = true;
        #};
        terminal.toggleterm = {
          enable = true;
          lazygit = {
            enable = true;
            direction = "float";
          };
        };
        notify.nvim-notify.enable = true;
        clipboard = {
          enable = true;
          registers = "unnamedplus";
        };
        diagnostics.nvim-lint.enable = true;
        autopairs.nvim-autopairs.enable = true;
        comments.comment-nvim.enable = true;
        diagnostics.enable = true;

        # Custom plugins
        startPlugins = with pkgs.vimPlugins; [
          plenary-nvim # Required dependency
          # claude-code integration
          (pkgs.vimUtils.buildVimPlugin {
            pname = "claude-code.nvim";
            version = "2024-07-23";
            src = pkgs.fetchFromGitHub {
              owner = "greggh";
              repo = "claude-code.nvim";
              rev = "main"; # Or use a specific commit
              sha256 = "sha256-ZEIPutxhgyaAhq+fJw1lTO781IdjTXbjKy5yKgqSLjM="; # Replace with actual hash after first run
            };
          })
          github-nvim-theme
          catppuccin-nvim
          kanagawa-nvim
          tokyonight-nvim
          gruvbox-nvim
          onedark-nvim
          # themery
          (pkgs.vimUtils.buildVimPlugin {
            name = "themery.nvim";
            src = pkgs.fetchFromGitHub {
              owner = "zaldih";
              repo = "themery.nvim";
              rev = "main"; # or use a specific commit
              sha256 = "sha256-1I1fr4Hq6547pyj1yUq9yoYjnc/FO0z+x0lrXkwaLXM=";
            };
          })
        ];

        # Configure claude-code.nvim
        luaConfigPost = ''
           -- Claude Code configuration
           require("claude-code").setup({
             window = {
               position = "current",
               enter_insert = true,
               hide_numbers = true,
               hide_signcolumn = true,
             },
             refresh = {
               enable = true,
               updatetime = 100,
               timer_interval = 1000,
               show_notifications = true,
             },
             git = {
               use_git_root = true,
             },
             command = "claude",
             keymaps = {
               toggle = {
                 normal = "<C-,>",
                 terminal = "<C-,>",
               },
               window_navigation = true,
               scrolling = true,
             }
           })

          -- Themery configuration
          require("themery").setup({
            themes = {
              -- Basic theme entries
              "catppuccin",
              "gruvbox",
              "kanagawa",
              "onedark",
              "tokyonight",

              -- Or with custom names and variants
            },

            -- Enable live preview while browsing
            livePreview = true,
          })
          -- Create a keybinding to open the theme picker
          vim.keymap.set("n", "<leader>ct", ":Themery<CR>", { desc = "Open theme picker" })
        '';

        # Custom keymaps
        keymaps = [
          {
            key = "<leader>gb";
            action = "<cmd>Git blame<CR>";
            mode = "n";
            desc = "Git Blame";
          }
          {
            key = "<C-n>";
            action = "<Cmd>Neotree toggle<CR>";
            mode = "n";
            desc = "Neo-Tree";
          }

          # == Terminals ==
          {
            key = "<C-BS>";
            action = "<C-\\><C-n>";
            mode = "t";
            desc = "Exit terminal mode";
          }
          # Quick terminal toggles
          {
            key = "<C-space>";
            action = "<cmd>ToggleTerm<CR>";
            mode = "n";
            desc = "Toggle terminal";
          }
          {
            key = "<C-space>";
            action = "<cmd>ToggleTerm<CR>";
            mode = "t";
            desc = "Toggle terminal";
          }
          # Directional terminals
          {
            key = "<leader>th";
            action = "<cmd>ToggleTerm direction=horizontal<CR>";
            mode = "n";
            desc = "Terminal horizontal";
          }
          {
            key = "<leader>tv";
            action = "<cmd>ToggleTerm direction=vertical<CR>";
            mode = "n";
            desc = "Terminal vertical";
          }
          {
            key = "<leader>tf";
            action = "<cmd>ToggleTerm direction=float<CR>";
            mode = "n";
            desc = "Terminal float";
          }
          {
            key = "<leader>tt";
            action = "<cmd>ToggleTerm direction=tab<CR>";
            mode = "n";
            desc = "Terminal tab";
          }
          # Multiple terminals
          {
            key = "<leader>t1";
            action = "<cmd>1ToggleTerm<CR>";
            mode = "n";
            desc = "Terminal 1";
          }
          {
            key = "<leader>t2";
            action = "<cmd>2ToggleTerm<CR>";
            mode = "n";
            desc = "Terminal 2";
          }
          {
            key = "<leader>t3";
            action = "<cmd>3ToggleTerm<CR>";
            mode = "n";
            desc = "Terminal 3";
          }
          # Terminal navigation (from terminal mode to other windows)
          #{ key = "<C-h>"; action = "<C-\\><C-n><C-w>h"; mode = "t"; desc = "Terminal go left"; }
          #{ key = "<C-j>"; action = "<C-\\><C-n><C-w>j"; mode = "t"; desc = "Terminal go down"; }
          #{ key = "<C-k>"; action = "<C-\\><C-n><C-w>k"; mode = "t"; desc = "Terminal go up"; }
          #{ key = "<C-l>"; action = "<C-\\><C-n><C-w>l"; mode = "t"; desc = "Terminal go right"; }

          # == Buffers ==
          # Buffer navigation
          {
            key = "<S-h>";
            action = "<cmd>bprevious<CR>";
            mode = "n";
            desc = "Previous buffer";
          }
          {
            key = "<S-l>";
            action = "<cmd>bnext<CR>";
            mode = "n";
            desc = "Next buffer";
          }
          # Jump to specific buffers
          {
            key = "<leader>1";
            action = "<cmd>lua vim.api.nvim_set_current_buf(vim.t.bufs[1])<CR>";
            mode = "n";
            desc = "Buffer 1";
          }
          {
            key = "<leader>2";
            action = "<cmd>lua vim.api.nvim_set_current_buf(vim.t.bufs[2])<CR>";
            mode = "n";
            desc = "Buffer 2";
          }
          {
            key = "<leader>3";
            action = "<cmd>lua vim.api.nvim_set_current_buf(vim.t.bufs[3])<CR>";
            mode = "n";
            desc = "Buffer 3";
          }
          {
            key = "<leader>4";
            action = "<cmd>lua vim.api.nvim_set_current_buf(vim.t.bufs[4])<CR>";
            mode = "n";
            desc = "Buffer 4";
          }
          {
            key = "<leader>5";
            action = "<cmd>lua vim.api.nvim_set_current_buf(vim.t.bufs[5])<CR>";
            mode = "n";
            desc = "Buffer 5";
          }
          {
            key = "<leader>bd";
            action = "<cmd>bdelete<CR>";
            mode = "n";
            desc = "Delete buffer";
          }
          # Delete specific buffers
          {
            key = "<leader>bD";
            action = "<cmd>bdelete!<CR>";
            mode = "n";
            desc = "Force delete buffer";
          }
          {
            key = "<leader>bo";
            action = "<cmd>%bd|e#|bd#<CR>";
            mode = "n";
            desc = "Close other buffers";
          }
          {
            key = "<leader><space>";
            action = "<cmd>Telescope buffers<CR>";
            mode = "n";
            desc = "List buffers";
          }
          # Last Buffer Toggle
          {
            key = "<leader>bl";
            action = "<cmd>b#<CR>";
            mode = "n";
            desc = "Last buffer";
          }

          # Claude code
          # Claude Code keymaps
          {
            key = "<leader>ac";
            action = "<cmd>ClaudeCode<CR>";
            mode = "n";
            desc = "Toggle Claude Code";
          }
          {
            key = "<C-,>";
            action = "<cmd>ClaudeCode<CR>";
            mode = "n";
            desc = "Toggle Claude Code";
          }
          {
            key = "<C-,>";
            action = "<cmd>ClaudeCode<CR>";
            mode = "t";
            desc = "Toggle Claude Code";
          }
        ];

        extraPackages = with pkgs; [
          vscode-js-debug
        ];

        # options
        options = {
          tabstop = 2;
          softtabstop = 2;
          shiftwidth = 2;
          expandtab = true;
          smartindent = true;
          updatetime = 50; # Faster completion
          /*
             timeoutlen = 300; # Faster key sequence completion
          relativenumber = true; # Relative line numbers
          */
          scrolloff = 8; # Keep 8 lines above/below cursor
          signcolumn = "yes"; # Always show sign column
          #colorcolumn = "80"; # Show 80 char limit
          undofile = true; # Persistent undo
          swapfile = false; # No swap files
          backup = false; # No backup files
          incsearch = true; # Incremental search
          termguicolors = true; # True color support
        };
      };
    };
  };
}
