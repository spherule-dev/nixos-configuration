{ ... }:

{
  # Temporary placeholder for dry-build evaluation; replace with output from nixos-generate-config
  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
}
