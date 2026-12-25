{ config, lib, ... }:
{
  # GPU configuration template (reusable module).
  # Machines pick the combo that matches their hardware and set bus IDs
  # (detected via ./scripts/detect-gpu.sh). Values here are mkDefault —
  # machine config can override.
  #
  # Usage in hosts/<machine>/default.nix:
  #   gpu.mode = "intel-nvidia-prime";   # or "nvidia-dedicated" / "intel-only"
  #   gpu.intelBusID = "PCI:0:2:0";
  #   gpu.nvidiaBusID = "PCI:6:0:0";
  #
  # Requires: nixpkgs.config.allowUnfree (NVIDIA driver is unfree).
  # The module activates only for the three NVIDIA modes — `intel-only` means
  # "no NVIDIA config" and must not enable the driver or PRIME offload
  # (nixpkgs asserts bus IDs whenever offload is enabled).
  options.gpu = {
    mode = lib.mkOption {
      type = lib.types.enum [
        "intel-nvidia-prime"
        "amd-nvidia-prime"
        "nvidia-dedicated"
        "intel-only"
      ];
      default = "intel-only";
      description = "GPU configuration mode";
    };
    intelBusID = lib.mkOption {
      type = lib.types.str;
      default = "PCI:0:2:0";
    };
    nvidiaBusID = lib.mkOption {
      type = lib.types.str;
      default = "PCI:1:0:0";
    };
    amdBusID = lib.mkOption {
      type = lib.types.str;
      default = "PCI:0:0:0";
    };
  };

  # NOTE: `mode` alone decides whether the NVIDIA stack is configured — there
  # is no separate on/off switch. With the default `intel-only`, forcing the
  # stack on with no bus ID set trips nixpkgs' assertion "When NVIDIA PRIME is
  # enabled, the GPU bus IDs must be configured"
  config = lib.mkIf (config.gpu.mode != "intel-only") {
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia = {
      modesetting.enable = lib.mkDefault true;
      nvidiaSettings = lib.mkDefault true;
      open = lib.mkDefault false;
      prime = {
        # gpu.mode is an explicit user choice — override nixpkgs defaults
        offload.enable = lib.mkForce (config.gpu.mode != "nvidia-dedicated");
        offload.enableOffloadCmd = lib.mkForce (config.gpu.mode != "nvidia-dedicated");
        # Only set the bus ID matching the mode (nixpkgs asserts no Intel+AMD mix)
        intelBusId = lib.mkIf (config.gpu.mode == "intel-nvidia-prime") (
          lib.mkDefault config.gpu.intelBusID
        );
        nvidiaBusId = lib.mkDefault config.gpu.nvidiaBusID;
        amdgpuBusId = lib.mkIf (config.gpu.mode == "amd-nvidia-prime") (lib.mkDefault config.gpu.amdBusID);
      };
    };
    hardware.graphics = {
      enable = lib.mkDefault true;
      enable32Bit = lib.mkDefault true;
    };
    environment.sessionVariables = {
      LIBVA_DRIVER_NAME = lib.mkDefault (
        if config.gpu.mode == "nvidia-dedicated" then "nvidia" else "iHD"
      );
      VDPAU_DRIVER = lib.mkDefault "va_gl";
    };
  };
}
