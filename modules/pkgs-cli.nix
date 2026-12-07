{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vim
    neovim
    tmux
    git
    wget
    curl
    unzip
    hyfetch
    distrobox
    libgcc
    btop
  ];
}
