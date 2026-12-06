{ config, lib, pkgs, ... }:

{
  
  imports = [
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/pkgs-cli.nix
    ../../modules/server
    ../../modules/server/storage.nix
    ../../modules/server/podman.nix
    ../../modules/server/media.nix
  ];

  networking.hostName = "kagehana";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;

  # Set to the NixOS release installed on this laptop, such as "26.05"
  system.stateVersion = "26.05";
}
