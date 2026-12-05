{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    pkgs.btop-rocm
    rocmPackages.clr.icd
    rocmPackages.rocminfo
    rocmPackages.rocm-smi
    clinfo
    rocmPackages.hipsparse
    rocmPackages.hipblas
    rocmPackages.hipfft
    rocmPackages.hiprand
    rocmPackages.hipsolver
    rocmPackages.rocblas
    rocmPackages.miopen
    rocmPackages.rccl
  ];
}
