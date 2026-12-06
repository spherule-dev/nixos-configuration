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
    containers = {
      # Example: Navidrome (lightweight music server)
      navidrome = {
        image = "deluan/navidrome:latest";
        ports = [ "4533:4533" ];
        user = "1000:2000"; # sphere UID : media GID
        volumes = [
          "/srv/containers/navidrome:/data"
          "/srv/media/music:/music:ro"
        ];
        environment = {
          ND_SCANSCHEDULE = "1h";
          ND_LOGLEVEL = "info";
        };
      };
    };
  };

  networking.firewall.allowedTCPPorts = [
    4533 # Navidrome
  ];
}
