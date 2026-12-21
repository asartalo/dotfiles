{ config, pkgs, ... }:

{

  imports = [
    ./programs/sh.nix
    ./programs/neovim.nix
    ./programs/zellij.nix
    # ./programs/alacritty/default.nix
    # ./programs/librewolf.nix
  ];

  # Crashing in nautilus
  xdg.mime.enable = false;

  # Use catpuccin theme https://github.com/catppuccin/nix
  catppuccin = {
    autoEnable = true;
    flavor = "mocha";

    starship.enable = true;
    alacritty.enable = true;
  };

  home = {
    username = "wayne";
    homeDirectory = "/home/wayne";

    # This value determines the home Manager release that your
    # configuration is compatible with. This helps avoid breakage
    # when a new home Manager release introduces backwards
    # incompatible changes.
    #
    # You can update home Manager without changing this value. See
    # the home Manager release notes for a list of state version
    # changes in each release.
    stateVersion = "23.11";

    sessionVariables = {
      EDITOR = "nvim";
      # ZSH_CUSTOM = "$HOME/.config/oh-my-zsh";
    };

    # Packages that should be installed to the user profile.
    packages = with pkgs; [
      bat # cat replacement written in Rust
      cargo-binstall # for installing cargo/rust binaries
      curl
      devenv # reproducible development environments
      eza # ls replacement
      fastfetch # replaces neofetch - show-off OS
      # exercism
      gnupg # gpg
      home-manager
      htop
      # lorri # Easy Nix shell
      lua
      nh # nix helper
      # nix-output-monitor # provides the command nom works just like nix w/ better logs
      pay-respects # terminal command correction - alternative to thefuck
      ripgrep # recursively searches directories for a regex pattern
      # silver-searcher # -- no longer maintained
      skim # command-line fuzzy finder written in Rust
      tree
      watchexec # directory and file watcher then run scripts
      wget
      which
      yt-dlp
      zi

      # custom
      (pkgs.callPackage ./fonts/fira-code-nf-complete.nix { })
    ];

    file = {
      # ".config/foo/bar.conf".source = ./config/foo/bar.conf
    };
  };

  programs = {
    direnv = {
      enable = true;
      enableZshIntegration = true;
      enableBashIntegration = true;
    };

    # basic configuration of git, please change to your own
    git = {
      enable = true;
      settings = {
        user.name = "Wayne Duran";
        user.email = "asartalo@gmail.com";
        init.defaultBranch = "main";
      };
    };

    # starship - an customizable prompt for any shell
    starship = {
      enable = true;

      # custom settings
      settings = {
        add_newline = true;

        character = {
          success_symbol = "[►](bold green)";
          error_symbol = "[●](bold red)";
          vimcmd_symbol = "[■](bold green)";
          vimcmd_replace_one_symbol = "[■](bold purple)";
          vimcmd_replace_symbol = "[■](bold purple)";
          vimcmd_visual_symbol = "[■](bold yellow)";
        };
        git_status = {
          format = "([\\[$all_status$ahead_behind\\]]($style) )";
          style = "red";
          stashed = "\\$";
          ahead = "⇡";
          behind = "⇣";
          up_to_date = "";
          diverged = "⇕";
          conflicted = "=";
          deleted = "×";
          renamed = "»";
          modified = "!";
          staged = "+";
          untracked = "?";
          typechanged = "";
          worktree_added = "";
          worktree_deleted = "";
          worktree_modified = "";
          worktree_typechanged = "";
          index_added = "";
          index_deleted = "";
          index_modified = "";
          index_typechanged = "";
          ignore_submodules = false;
          disabled = false;
          use_git_executable = false;
            };
	      package.disabled = true;
        aws.disabled = true;
        gcloud.disabled = true;
        line_break.disabled = true;
        format = "[╭─](bold grey) $username$hostname$localip$shlvl$singularity$kubernetes$nats$directory$vcsh$fossil_branch$fossil_metrics$git_branch$git_commit$git_state$git_metrics$git_status$hg_branch$hg_state$pijul_channel$docker_context$package$bun$c$cmake$cobol$cpp$daml$dart$deno$dotnet$elixir$elm$erlang$fennel$fortran$gleam$golang$gradle$haskell$haxe$helm$java$julia$kotlin$lua$maven$mojo$nim$nodejs$ocaml$odin$opa$perl$php$pulumi$purescript$python$quarto$raku$rlang$red$ruby$rust$scala$solidity$swift$terraform$typst$vlang$vagrant$xmake$zig$buf$guix_shell$nix_shell$conda$pixi$meson$spack$memory_usage$aws$gcloud$openstack$azure$scaleway$direnv$env_var$mise$crystal$custom$sudo$cmd_duration$line_break$jobs$battery$time$status$container$netns$os$shell
[╰](bold grey)$character";
      };
    };

    # alacritty - a cross-platform, GPU-accelerated terminal emulator
    # alacritty = {
    #   enable = true;

    #   # custom settings
    #   settings = {
    #     env.TERM = "xterm-256color";
    #     font = {
    #       size = 14;
    #       # draw_bold_text_with_bright_colors = true;
    #     };
    #     scrolling.multiplier = 5;
    #     selection.save_to_clipboard = true;
    #   };
    # };

  };
}

