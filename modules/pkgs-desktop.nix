{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    alacritty
    pkgs.windowmaker
    pkgs.vivaldi
    pkgs.vivaldi-ffmpeg-codecs
    pkgs.ffmpeg
    pkgs.kdePackages.kdenlive
    pkgs.krita
    pkgs.pavucontrol
    pkgs.bluetuith
    pkgs.zoom-us
    pkgs.vesktop
    pkgs.thunar
    tigervnc
    x11vnc
    virtio-win
    freerdp
    qbittorrent
    flatpak
    libreoffice

    # WindowMaker dockapps and tray helpers
    pkgs.dockapps.cputnik
    (dockapps.wmCalClock.overrideAttrs (old: {
      preBuild = ''
        cd Src
        makeFlagsArray+=(
          CC="cc -std=gnu17"
          INCDIR="-I${libx11.dev}/include -I${libxext.dev}/include -I${libxpm.dev}/include"
          LIBDIR="-L${libx11}/lib -L${libxext}/lib -L${libxpm}/lib"
        )
      '';
      installPhase = ''
        mkdir -p $out/bin $out/share/man/man1
        cp wmCalClock $out/bin/
        cp wmCalClock.1 $out/share/man/man1/ 2>/dev/null || true
      '';
    }))
    networkmanagerapplet
    pasystray
    windowmaker.passthru.dockapps.wmsystemtray
  ];
}
