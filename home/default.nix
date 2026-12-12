{ pkgs, ... }:

{
  programs.home-manager.enable = true;

  home = {
    stateVersion = "26.11";
    preferXdgDirectories = true;
  };

  xdg = {
    enable = true;
    localBinInPath = true;
  };

  multiverse = {
    enable = true;
    config.allowUnfree = true;
  };

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/etc/nix-darwin";
  };

  programs.discord.enable = true;

  home.packages = with pkgs; [
    slack
    element-desktop
    wechat
    qq

    iina
    keka

    duckdb

    vim
    neovim
    helix
    zed-editor
    lapce

    spotify

    nixd
    nil

    google-chrome

    gleam

    raycast

    obsidian
  ];
}
