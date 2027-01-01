{
  lib,
  pkgs,
  ...
}: let
  pyEnv = pkgs.python3.withPackages (p: [pkgs.qtile-unwrapped]);
in {
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;

  home-manager.users.toh995 = {
    # DO NOT CHANGE
    home.stateVersion = "22.11";

    programs.home-manager.enable = true;

    # Auto-start qtile on login
    programs.zsh = {
      enable = true;
      # profileExtra = ''
      #   if [ -z $DISPLAY ] && [ $XDG_VTNR -eq 1 ]; then
      #     ${pyEnv}/bin/qtile start -b wayland
      #     ${pyEnv}/bin/qtile start -b wayland --config $HOME/.dotfiles-nix/modules/home-manager/qtile/config.py
      #   fi
      # '';
    };

    # Set some default env vars
    home.sessionVariables = {
      BROWSER = "brave-origin";
      EDITOR = "nvim";
      MANPAGER = "less";
      PAGER = "less";
      VISUAL = "nvim";
    };

    # Allow font installations
    fonts.fontconfig.enable = true;

    # Set mouse cursor
    home.pointerCursor = {
      enable = true;
      # package = pkgs.catppuccin-cursors.mochaDark;
      # name = "Catppuccin-Mocha-Dark-Cursors";
      # package = pkgs.phinger-cursors;
      # name = "phinger-cursors";
      # size = 32;
      package = pkgs.apple-cursor;
      name = "macOS";
      size = 24;
      gtk.enable = true;
    };

    home.packages = with pkgs; [
      # GUI programs
      alacritty
      brave-origin
      dunst
      (lib.hiPrio firefox)
      flameshot
      keepassxc
      libreoffice
      obsidian
      pcmanfm
      rofi
      udiskie
      zathura

      # nand2tetris
      jdk

      # CLI programs
      btop
      delta
      eza
      fastfetch
      fzf
      git
      jq
      kopia
      lazygit
      nnn
      pipe-viewer
      rclone
      ripgrep
      spotify-player
      tealdeer
      tmux
      trash-cli
      unzip
      xsel
      zoxide

      # CLI utils
      libnotify # send notifications
      pamixer # introspect on sound
      xdg-utils # xdg-open

      # zsh
      zsh-powerlevel10k
      zsh-vi-mode

      # Neovim
      vim
      neovim
      # NOTE:
      # Normally, we would use mason.nvim to install
      # language servers and formatters.
      #
      # In particular, mason.nvim will download binaries for each
      # language server and formatter.
      #
      # HOWEVER, this is problematic for NixOS - generally speaking,
      # the distro won't run binaries, unless they are installed by
      # Nix itself.
      #
      # So we'll install the language servers and formatters here.

      # formatter
      efm-langserver
      # bash
      bash-language-server
      bats
      shfmt
      # go
      # delve
      # golangci-lint
      # golangci-lint-langserver
      # gopls
      # haskell
      cabal-install
      ghc
      haskell-language-server
      haskellPackages.fourmolu
      # lua
      lua-language-server
      stylua
      # nix
      alejandra # formatter
      nil # lsp
      # python
      black # formatter
      pyright # type-checker
      python313Packages.python-lsp-server
      ruff # linter
      # rocq
      rocq-core
      rocqPackages.stdlib
      rocqPackages_9_1.coq-lsp

      # nvim build dependencies
      # CLI to build latex
      tree-sitter
      # for nvim-treesitter
      gcc
      # for markdown-preview
      nodejs
      yarn
      # for telescope fzf
      gnumake
    ];

    imports = [
      ./alacritty
      ./bash
      ./brave
      ./direnv
      ./dunst
      ./firefox
      ./flameshot
      ./git
      ./lazygit
      ./npm
      ./pcmanfm
      ./python
      ./qtile
      ./rocq
      ./rofi
      ./scripts
      ./spotify-player
      ./tealdeer
      ./theming
      ./tmux
      ./udiskie
      ./xdg
      ./zathura
      ./zsh
    ];
  };
}
