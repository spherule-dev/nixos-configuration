{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/desktop-niri.nix
    ../../modules/virt.nix
    ../../modules/pkgs-cli.nix
    ../../modules/pkgs-desktop.nix
    ../../modules/pkgs-gaming.nix
    ../../modules/pkgs-rocm.nix
    ../../modules/gpu-rocm-ai.nix
  ];

  networking.hostName = "masamune";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  users.users.sphere.extraGroups = [ "video" "render" "libvirtd" ];

  swapDevices = [ {
    device = "/var/lib/swapfile";
    size = 32 * 1024;
  } ];

  systemd.targets.sleep.enable = false;
  systemd.targets.suspend.enable = false;
  systemd.targets.hibernate.enable = false;
  systemd.targets.hybrid-sleep.enable = false;

  programs.steam.enable = true;

  system.stateVersion = "26.05";
}
