{ config, lib, pkgs, ... }:

{
  programs.niri.enable = true;

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --greeting \"MASAMUNE // NIRI WAYLAND\" --cmd ${pkgs.niri}/bin/niri-session";
        user = "greeter";
      };
    };
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  security.rtkit.enable = true;

  services.flatpak.enable = true;
  xdg.portal = {
    enable = true;
    config.common.default = "*";
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
  };

  fonts.packages = with pkgs; [
    terminus_font
    dejavu_fonts
    nerd-fonts.terminess-ttf
    nerd-fonts.dejavu-sans-mono
  ];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  security.pam.services.gtklock = {};

environment.systemPackages = with pkgs; [
    xwayland-satellite
    tuigreet
    waybar
    fuzzel
    mako
    swaybg
    wl-clipboard
    cliphist
    grim
    slurp
    satty
    gtklock
    swayidle
    brightnessctl
    playerctl
    imv
    mpv
    starship
    phinger-cursors
    yazi
    ffmpeg
    jq
    poppler
    ripgrep
    wbg
    ((emacsPackagesFor emacs-pgtk).emacsWithPackages (epkgs: with epkgs; [
      magit
      nix-mode
      kdl-mode
      which-key
      vertico
      orderless
      marginalia
    ]))
  ];

}
