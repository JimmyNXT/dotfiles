{ ... }: {
  # GTX 1050 Ti (Pascal, GP107): compute-only (CUDA), does not drive a display.
  #
  # hardware.nvidia.* only activates ("hardware.nvidia.enabled") once "nvidia"
  # is listed in services.xserver.videoDrivers. Without PRIME, adding it there
  # makes X configure *only* the nvidia card for display (no Device section is
  # generated for the other GPU), which would break the real display driven by
  # the other GPU. So instead of relying on hardware.nvidia (which would be a
  # no-op here), the driver is wired up by hand: blacklist nouveau, build and
  # load the nvidia kernel module, and register its userspace libs/binaries.
  flake.nixosModules.nvidia = { config, pkgs, ... }: let
    # nixpkgs' .stable/.production branches moved to driver 595.x, which dropped
    # Maxwell/Pascal/Volta; legacy_580 (580.x) is the last branch that still
    # supports this card. Pascal has no open-source kernel module, so this uses
    # the proprietary one (nvidiaPackage.mod) unconditionally.
    nvidiaPackage = config.boot.kernelPackages.nvidiaPackages.legacy_580;
  in {
    nixpkgs.config.allowUnfree = true; # the NVIDIA driver is unfree

    boot.blacklistedKernelModules = [ "nouveau" "nvidiafb" ];
    boot.extraModulePackages = [ nvidiaPackage.mod ];
    boot.kernelModules = [ "nvidia" ];
    # nvidia-uvm (required by CUDA) is loaded lazily once "nvidia" is up and its
    # udev rules below have created the device nodes.
    boot.extraModprobeConfig = "softdep nvidia post: nvidia-uvm";

    services.udev.extraRules = ''
      KERNEL=="nvidia", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidiactl c 195 255'"
      KERNEL=="nvidia", RUN+="${pkgs.runtimeShell} -c 'for i in $$(cat /proc/driver/nvidia/gpus/*/information | grep Minor | cut -d \  -f 4); do mknod -m 666 /dev/nvidia$${i} c 195 $${i}; done'"
      KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'"
      KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm-tools c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 1'"
    '';

    hardware.graphics = {
      enable = true;
      extraPackages = [ nvidiaPackage.out ];
    };

    environment.systemPackages = [ nvidiaPackage.bin pkgs.nvtopPackages.nvidia ];
  };
}
