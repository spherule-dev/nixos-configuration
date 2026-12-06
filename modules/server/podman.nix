{ config, lib, pkgs, ... }:

{
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
    autoPrune = {
      enable = true;
      dates = "weekly";
    };
  };

  systemd.tmpfiles.rules = [
    "d /srv/containers/navidrome 0755 root root -"
    "d /srv/media/music 0775 sphere users -"
  ];

  virtualisation.oci-containers = {
    backend = "podman";
    containers.navidrome = {
      image = "docker.io/deluan/navidrome:latest";
      autoStart = true;
      ports = [ "4533:4533" ];
      environment = {
        ND_DATAFOLDER = "/data";
        ND_MUSICFOLDER = "/music";
        ND_SCANSCHEDULE = "1h";
        ND_LOGLEVEL = "info";
      };
      volumes = [
        "/srv/containers/navidrome:/data"
        "/srv/media/music:/music:ro"
      ];
    };
  };

  networking.firewall.allowedTCPPorts = [
    4533 # Navidrome
  ];
}
