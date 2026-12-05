{ config, lib, pkgs, ... }:

let
  freezeAiModels = pkgs.writeShellScript "freeze-ai-models" ''
    for model in $(${pkgs.ollama-rocm}/bin/ollama ps | ${pkgs.gawk}/bin/awk 'NR>1 {print $1}'); do
      ${pkgs.ollama-rocm}/bin/ollama stop "$model"
    done
  '';
in
{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.amdgpu.opencl.enable = true;
  nixpkgs.config.rocmSupport = true;

  environment.variables = {
    ROCR_VISIBLE_DEVICES = "0";
    HIP_VISIBLE_DEVICES = "0";
  };

  systemd.tmpfiles.rules =
    let
      rocmEnv = pkgs.symlinkJoin {
        name = "rocm-combined";
        paths = with pkgs.rocmPackages; [
          rocblas
          hipblas
          clr
        ];
      };
    in [
      "L+    /opt/rocm   -    -    -     -    ${rocmEnv}"
    ];

  services.ollama = {
    enable = true;
    package = pkgs.ollama-rocm;
    environmentVariables = {
      OLLAMA_MAX_LOADED_MODELS = "1";
      OLLAMA_KEEP_ALIVE = "1m";
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";
      OLLAMA_CONTEXT_LENGTH = "16384";
    };
    loadModels = [
      "gemma4:12b"
      "mistral-small3.2:24b"
      "qwen2.5-coder:14b"
    ];
  };

  services.open-webui = {
    enable = true;
    port = 8080;
    environment = {
      OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
    };
  };

  programs.gamemode = {
    enable = true;
    settings = {
      general = {
        renice = 10;
      };
      custom = {
        start = "${freezeAiModels}";
      };
    };
  };

  users.users.sphere.extraGroups = [ "video" "render" "gamemode" ];
}
