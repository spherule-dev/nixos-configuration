{ config, lib, pkgs, ... }:

{
  services.jellyfin = {
    enable = true;
    openFirewall = true; # Opens 8096 (HTTP) and DLNA/discovery ports
    group = "media";
  };

  # Enable VAAPI/QSV hardware acceleration if kagehana has an Intel/AMD iGPU
  hardware.graphics.enable = true;
  users.users.jellyfin.extraGroups = [ "video" "render" ];

  environment.systemPackages = with pkgs; [
    jellyfin
    jellyfin-web
    jellyfin-ffmpeg
  ];
}
