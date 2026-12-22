{ lib, pkgs, ... }:

let
  rexAgentKit = builtins.fetchGit {
    url = "https://github.com/theJiawen/rex-agent-kit";
    rev = "162640e98c6aa7eb42a789c0034b84cdbf15d696";
  };
in
{
  xdg.configFile = {
    "starship.toml" = {
      source = ../../config/starship/starship.toml;
      force = true;
    };

    "rex/init.lua" = {
      source = ../../config/rex/init.lua;
      force = true;
    };

    "rex/agent-kit" = {
      source = "${rexAgentKit}/lua";
      force = true;
    };

    "zellij" = {
      source = ../../config/zellij;
      recursive = true;
      force = true;
    };

    "yazi" = {
      source = ../../config/yazi;
      recursive = true;
      force = true;
    };

    "fastfetch" = {
      source = ../../config/fastfetch;
      recursive = true;
      force = true;
    };

    "ghostty" = {
      source = ../../config/ghostty;
      recursive = true;
      force = true;
    };

    "lazygit" = {
      source = ../../config/lazygit;
      recursive = true;
      force = true;
    };

    "herdr" = {
      source = ../../config/herdr;
      recursive = true;
      force = true;
    };

    "worktrunk" = {
      source = ../../config/worktrunk;
      recursive = true;
      force = true;
    };

    "git/.gitconfig.common" = {
      source = ../../config/git/.gitconfig.common;
      force = true;
    };

    "git/ignore" = {
      source = ../../config/git/ignore;
      force = true;
    };
  };

  home.file = {
    ".aliases" = {
      source = ../../config/bash/.aliases;
      force = true;
    };

    ".bash_profile" = {
      source = ../../config/bash/.bash_profile;
      force = true;
    };

    ".exports" = {
      source = ../../config/bash/.exports;
      force = true;
    };

    ".functions" = {
      source = ../../config/bash/.functions;
      force = true;
    };

    ".path" = {
      source = ../../config/bash/.path;
      force = true;
    };

    ".zshrc" = {
      source = ../../config/zsh/.zshrc;
      force = true;
    };

    ".zsh_plugins.txt" = {
      source = ../../config/zsh/.zsh_plugins.txt;
      force = true;
    };

    ".zsh.d/_flamegraph" = {
      source = ../../config/zsh/.zsh.d/_flamegraph;
      force = true;
    };

    ".local/bin/rex-wall" = {
      source = "${rexAgentKit}/bin/rex-wall";
      force = true;
    };

    ".local/bin/configure-oss-git" = {
      source = ../../scripts/bin/configure-oss-git;
      executable = true;
      force = true;
    };

    ".local/bin/nix-build" = {
      source = ../../scripts/bin/nix-build;
      executable = true;
      force = true;
    };

    ".local/bin/zrun" = {
      source = ../../scripts/bin/zrun;
      executable = true;
      force = true;
    };
  };

  # Spaceman's Settings UI rewrites config.toml atomically, so it must be a
  # writable copy, not a read-only symlink into the Nix store.
  home.activation.spacemanConfig = lib.mkIf pkgs.stdenv.isDarwin
    (lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      dir="$HOME/Library/Application Support/Spaceman"
      ${pkgs.coreutils}/bin/mkdir -p "$dir"
      ${pkgs.coreutils}/bin/rm -f "$dir/config.toml"
      ${pkgs.coreutils}/bin/install -m 0644 ${../../config/spaceman/config.toml} "$dir/config.toml"
    '');
}
