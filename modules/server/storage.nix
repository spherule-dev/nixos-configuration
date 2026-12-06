{ config, lib, pkgs, ... }:

{
  # Shared group so sphere, Jellyfin, and Podman containers can read/write media cleanly
  users.groups.media.gid = 2000;
  users.users.sphere.extraGroups = [ "media" ];

  # Declarative directory tree with setgid (2775) so new files inherit the 'media' group
  systemd.tmpfiles.rules = [
    "d /srv/media 2775 sphere media -"
    "d /srv/media/movies 2775 sphere media -"
    "d /srv/media/shows 2775 sphere media -"
    "d /srv/media/music 2775 sphere media -"
    "d /srv/containers 0755 root root -"
  ];

  # Optional: Samba share so masamune can drop files onto kagehana over LAN/Tailscale
  services.samba = {
    enable = true;
    openFirewall = true;
    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = "kagehana";
        "security" = "user";
      };
      media = {
        path = "/srv/media";
        browseable = "yes";
        "read only" = "no";
        "guest ok" = "no";
        "create mask" = "0664";
        "directory mask" = "2775";
        "force group" = "media";
      };
    };
  };
}
