{ config, lib, pkgs, ... }:

{
  services.xserver.enable = true;

  services.xserver.displayManager.setupCommands = ''
    ${pkgs.xorg.xrandr}/bin/xrandr --output DP-2 --mode 1920x1080 --rate 240
  '';

  services.xserver.displayManager.lightdm = {
    enable = true;
    greeters.gtk.enable = true;
  };

  services.xserver.windowManager.windowmaker.enable = true;
  services.xserver.displayManager.defaultSession = "none+windowmaker";

  services.xserver.xkb.layout = "us";

  services.printing.enable = true;

  services.flatpak.enable = true;
  xdg.portal = {
    enable = true;
    config.common.default = "*";
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  security.rtkit.enable = true;

  fonts = {
    fontDir.enable = true;
    packages = with pkgs; [
      xorg.fontmiscmisc
      xorg.fontalias
      xorg.fontadobe100dpi
      xorg.fontadobe75dpi
    ];
  };
}
