{ config, lib, pkgs, ... }:

{
  services.libinput.enable = true;

  systemd.targets.sleep.enable = true;
  systemd.targets.suspend.enable = true;
  systemd.targets.hibernate.enable = true;
  systemd.targets.hybrid-sleep.enable = true;
}
