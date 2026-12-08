{ config, ... }:
{
  # btop reads the Intel iGPU via i915 perf events, which need CAP_PERFMON
  security.wrappers.btop = {
    owner = "root";
    group = "root";
    source = "${config.home-manager.users.user.programs.btop.package}/bin/btop";
    capabilities = "cap_perfmon+ep";
  };

  services.xserver.videoDrivers = [
    "modesetting" # Intel iGPU
    "nvidia"
  ];

  hardware.nvidia = {
    # Saves full VRAM on suspend; fixes corruption/crashes after wake.
    powerManagement.enable = true;
    # Turns off the GPU when idle (Turing or newer).
    powerManagement.finegrained = true;
    # Open kernel module, NVIDIA's recommendation for Turing and newer (RTX 3060 is Ampere).
    open = true;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };

      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
}
