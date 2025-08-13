{pkgs, ...}: let
  isMaximal = true;
in {
  # https://notashelf.github.io/nvf/options.html
  programs.nvf.enable = true;
  programs.nvf.settings = {
    vim = {
      viAlias = true;
      vimAlias = true;
      debugMode = {
        enable = false;
        level = 16;
        logFile = "/tmp/nvim.log";
      };

      spellcheck = {
        enable = true;
        #programmingWordlist.enable = isMaximal;
      };

      lsp = {
        # This must be enabled for the language modules to hook into
        # the LSP API.
        enable = true;

        formatOnSave = true;
        lspkind.enable = false;
        lightbulb.enable = false;
        lspsaga.enable = false;
        trouble.enable = true;
        lspSignature.enable = false; # conflicts with blink in maximal
        lspconfig.enable = true;
        otter-nvim.enable = false;
        nvim-docs-view.enable = false;
      };

      debugger = {
        nvim-dap = {
          enable = true;
          ui.enable = true;
        };
      };

      # This section does not include a comprehensive list of available language modules.
      # To list all available language module options, please visit the nvf manual.
      languages = {
        enableFormat = true;
        enableTreesitter = true;
        enableExtraDiagnostics = true;

        # Languages
        nix.enable = true;
        markdown.enable = true;
        bash.enable = true;
        clang.enable = false;
        css.enable = true;
        hcl.enable = true;
        html.enable = true;
        sql.enable = true;
        java.enable = false;
        kotlin.enable = false;
        ts.enable = true;
        go.enable = true;
        lua.enable = true;
        zig.enable = true;
        python.enable = true;
        terraform.enable = true;
        typst.enable = false;
        yaml.enable = true;
        rust = {
          enable = true;
          crates.enable = true;
        };

        # Language modules that are not as common.
        assembly.enable = false;
        astro.enable = false;
        nu.enable = false;
        csharp.enable = false;
        julia.enable = false;
        vala.enable = false;
        scala.enable = false;
        r.enable = false;
        gleam.enable = false;
        dart.enable = false;
        ocaml.enable = false;
        elixir.enable = false;
        haskell.enable = false;
        ruby.enable = false;
        fsharp.enable = false;

        tailwind.enable = true;
        svelte.enable = false;

        # Nim LSP is broken on Darwin and therefore
        # should be disabled by default. Users may still enable
        # `vim.languages.vim` to enable it, this does not restrict
        # that.
        # See: <https://github.com/PMunch/nimlsp/issues/178#issue-2128106096>
        nim.enable = false;
      };

      visuals = {
        nvim-scrollbar.enable = true;
        nvim-web-devicons.enable = true;
        nvim-cursorline.enable = true;
        cinnamon-nvim.enable = true;
        fidget-nvim.enable = false;

        highlight-undo.enable = false;
        indent-blankline.enable = false;

        # Fun
        # cellular-automaton.enable = false;
      };

      statusline = {
        lualine = {
          enable = true;
          #theme = "catppuccin";
        };
      };

      #theme = {
      #  enable = true;
      #  name = "everforest";
      #  style = "hard";
      #  transparent = true;
      #};

      autopairs.nvim-autopairs.enable = true;

      # nvf provides various autocomplete options. The tried and tested nvim-cmp
      # is enabled in default package, because it does not trigger a build. We
      # enable blink-cmp in maximal because it needs to build its rust fuzzy
      # matcher library.
      autocomplete = {
        nvim-cmp.enable = !isMaximal;
        blink-cmp.enable = isMaximal;
      };

      snippets.luasnip.enable = true;

      filetree = {
        neo-tree = {
          enable = true;
        };
      };

      tabline = {
        nvimBufferline = {
          enable = true;
          mappings = {
            closeCurrent = "<C-x>";
            cycleNext = "<C-]>";
            cyclePrevious = "<C-[";
          };
        };
      };

      treesitter.context.enable = true;

      binds = {
        whichKey.enable = true;
        cheatsheet.enable = true;
      };

      telescope.enable = true;

      git = {
        enable = true;
        gitsigns.enable = true;
        gitsigns.codeActions.enable = false; # throws an annoying debug message
        neogit.enable = isMaximal;
      };

      minimap = {
        minimap-vim.enable = false;
        codewindow.enable = false; # lighter, faster, and uses lua for configuration
      };

      dashboard = {
        dashboard-nvim.enable = false;
        alpha.enable = false;
      };

      notify = {
        nvim-notify.enable = true;
      };

      projects = {
        project-nvim.enable = isMaximal;
      };

      utility = {
        ccc.enable = false;
        vim-wakatime.enable = false;
        diffview-nvim.enable = true;
        yanky-nvim.enable = false;
        icon-picker.enable = false;
        surround.enable = true;
        leetcode-nvim.enable = false;
        multicursors.enable = false;
        smart-splits.enable = false;
        undotree.enable = true;
        nvim-biscuits.enable = false;

        motion = {
          hop.enable = true;
          leap.enable = true;
          precognition.enable = false;
        };
        images = {
          image-nvim.enable = false;
          img-clip.enable = isMaximal;
        };
        yazi-nvim = {
          enable = true;
          mappings = {
            openYazi = "<leader>e";
            openYaziDir = "<leader>E"; # open in working dir
            yaziToggle = "<leader>-"; # resume last session
          };
        };
      };

      notes = {
        obsidian.enable = false; # FIXME: neovim fails to build if obsidian is enabled
        neorg.enable = false;
        orgmode.enable = false;
        mind-nvim.enable = isMaximal;
        todo-comments.enable = true;
      };

      terminal = {
        toggleterm = {
          enable = true;
          lazygit.enable = true;
        };
      };

      clipboard = {
        enable = true;
        registers = "unnamedplus";
      };

      ui = {
        borders.enable = false;
        noice.enable = false;
        colorizer.enable = false;
        modes-nvim.enable = false; # the theme looks terrible with catppuccin
        illuminate.enable = true;
        breadcrumbs = {
          enable = false;
          navbuddy.enable = false;
        };
        smartcolumn = {
          enable = true;
          setupOpts.custom_colorcolumn = {
            # this is a freeform module, it's `buftype = int;` for configuring column position
            nix = "110";
            ruby = "120";
            java = "130";
            go = [
              "90"
              "130"
            ];
          };
        };
        fastaction.enable = false;
      };

      assistant = {
        chatgpt.enable = false;
        copilot = {
          enable = false;
          cmp.enable = isMaximal;
        };
        codecompanion-nvim.enable = false;
        avante-nvim.enable = false;
      };

      session = {
        nvim-session-manager.enable = false;
      };

      gestures = {
        gesture-nvim.enable = false;
      };

      comments = {
        comment-nvim.enable = true;
      };

      #presence = {
      #  neocord.enable = false;
      #};

      keymaps = [
        {
          key = "<leader>tf";
          action = "<cmd>ToggleTerm direction=float<CR>";
          mode = "n";
          desc = "Terminal float";
        }
        {
          key = "<C-n>";
          action = "<Cmd>Neotree toggle<CR>";
          mode = "n";
          desc = "Neo-Tree";
        }
        {
          key = "<C-BS>";
          action = "<C-\\><C-n>";
          mode = "t";
          desc = "Exit terminal mode";
        }
        {
          key = "<C-space>";
          action = "<cmd>ToggleTerm direction = float<CR>";
          mode = "n";
          desc = "Toggle terminal";
        }
        {
          key = "<C-space>";
          action = "<cmd>ToggleTerm direction = float<CR>";
          mode = "t";
          desc = "Toggle terminal";
        }
        # buffers
        {
          key = "<C-]>";
          action = ":bnext<CR>";
          mode = "n";
          desc = "Next buffer";
        }
        {
          key = "<C-[>";
          action = ":bprev<CR>";
          mode = "n";
          desc = "Previous buffer";
        }
        {
          key = "<C-[>";
          action = ":bprev<CR>";
          mode = "n";
          desc = "Previous buffer";
        }
        # lsp
        # K -> view docs under cursor
        # g+r+r -> find references
        # space+l+* -> find definition/references/etc.
      ];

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

      # Custom plugins
      startPlugins = with pkgs.vimPlugins; [
        # Vague
        (pkgs.vimUtils.buildVimPlugin {
          name = "vague";
          src = pkgs.fetchFromGitHub {
            owner = "vague2k";
            repo = "vague.nvim";
            rev = "main";
            sha256 = "sha256-iPfg5kgoTZ8SVildkSQdqu/Qmt31XzlcuELldk/a27w=";
          };
        })
        # Kanagawa
        (pkgs.vimUtils.buildVimPlugin {
          name = "kanagawa";
          src = pkgs.fetchFromGitHub {
            owner = "rebelot";
            repo = "kanagawa.nvim";
            rev = "master";
            sha256 = "sha256-i54hTf4AEFTiJb+j5llC5+Xvepj43DiNJSq0vPZCIAg=";
          };
        })
        # Github
        (pkgs.vimUtils.buildVimPlugin {
          name = "github-theme";
          src = pkgs.fetchFromGitHub {
            owner = "projekt0n";
            repo = "github-nvim-theme";
            rev = "main";
            sha256 = "sha256-/A4hkKTzjzeoR1SuwwklraAyI8oMkhxrwBBV9xb59PA=";
          };
        })
      ];

      # Configure plugins
      luaConfigPost = ''
        -- Set font size for Neovide - use an actual font name
        if vim.g.neovide then
          -- Try one of these common Nerd Fonts:
          vim.o.guifont = "JetBrainsMono Nerd Font:h15"
          -- OR vim.o.guifont = "Hack Nerd Font:h15"
          -- OR vim.o.guifont = "FiraCode Nerd Font:h15"
          -- OR vim.o.guifont = "CaskaydiaCove Nerd Font:h15"
          -- OR vim.o.guifont = "Iosevka Nerd Font:h15"
        end

        -- Make animations faster (lower = faster)
        vim.g.neovide_scroll_animation_length = 0.1  -- Default is 0.3
        vim.g.neovide_cursor_animation_length = 0.05  -- Default is 0.13

        -- Optional: adjust cursor trail
        vim.g.neovide_cursor_trail_size = 0.4  -- Default is 0.8, lower = shorter trail

        -- Or disable animations entirely if you want instant movement
        -- vim.g.neovide_scroll_animation_length = 0
        -- vim.g.neovide_cursor_animation_length = 0
      '';
      luaConfigRC = {
        # configure default colorscheme
        colorscheme = ''
          require("vague").setup({
            -- optional configuration
            transparent = false,
            style = {
              comments = "italic",
              keywords = "bold",
            },
          })
          vim.cmd.colorscheme("vague")
        '';
      };
    };
  };
}
