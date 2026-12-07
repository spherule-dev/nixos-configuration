{ pkgs, ... }:
let
  spicetify-nix = import (builtins.fetchTarball {
    url = "https://github.com/Gerg-L/spicetify-nix/archive/master.tar.gz";
    # Optional: pin a sha256 hash here for reproducible builds
    # sha256 = "0000000000000000000000000000000000000000000000000000";
  }) { };
in
{
  imports = [
    spicetify-nix.nixosModules.default
  ];

  nixpkgs.config.allowUnfree = true;

  programs.spicetify = {
    enable = true;

    theme = spicetify-nix.packages.themes.catppuccin;
    colorScheme = "mocha";

    enabledExtensions = with spicetify-nix.packages.extensions; [
      adblock
      hidePodcasts
      shuffle
      spicyLyrics
      catJamSynced
    ];

    enabledCustomApps = with spicetify-nix.packages.apps; [
      newReleases
      lyricsPlus
    ];
  };
}
