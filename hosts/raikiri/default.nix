{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/desktop-niri.nix
    ../../modules/pkgs-cli.nix
    ../../modules/pkgs-desktop.nix
    ../../modules/spicetify.nix
  ];

  networking.hostName = "raikiri";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  
  programs.thunar.enable = true;
  programs.xfconf.enable = true; # Saves Thunar preferences and network bookmarks outside Xfce
  services.gvfs.enable = true;   # Provides smb://, sftp://, trash, and removable drive mounting

  users.users.sphere.extraGroups = [ "video" "render" ];

  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };
  
  fileSystems."/mnt/data" = {
    device = "/dev/disk/by-label/hdd500";
    fsType = "xfs";
    options = [ "defaults" "nofail" "noatime" ];
  };  

  systemd.targets.sleep.enable = true;
  systemd.targets.suspend.enable = true;
  systemd.targets.hibernate.enable = true;
  systemd.targets.hybrid-sleep.enable = true;


  system.stateVersion = "26.05";
}
