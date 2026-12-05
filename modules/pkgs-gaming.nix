{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    pkgs.steam
    pkgs.heroic
    pkgs.razergenie
    pkgs.prismlauncher
  ];
}
