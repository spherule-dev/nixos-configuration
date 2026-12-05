{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/laptop.nix
    ../../modules/pkgs-cli.nix
  ];

  networking.hostName = "raikiri";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;

  # Set to the NixOS release installed on this laptop, such as "26.05"
  system.stateVersion = "26.05";
}
