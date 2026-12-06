{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    alacritty
    vivaldi
    vivaldi-ffmpeg-codecs
    ffmpeg
    kdePackages.kdenlive
    krita
    pavucontrol
    bluetuith
    zoom-us
    vesktop
    thunar
    tigervnc
    virtio-win
    freerdp
    qbittorrent
    flatpak
    libreoffice
  ];
}
