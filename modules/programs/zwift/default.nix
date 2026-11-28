{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    inputs.zwift.nixosModules.zwift
  ];

  # NVIDIA GPU passthrough to the container. nvidia-container-toolkit generates
  # the CDI spec (/etc/cdi/nvidia.yaml) that podman consumes via the
  # --device=nvidia.com/gpu=all flag. Requires a reboot after first enable.
  hardware.nvidia-container-toolkit.enable = true;

  programs.zwift = {
    enable = true;
    image = "docker.io/netbrain/zwift";
    version = "1.126.0";
    # NVIDIA + podman uses CDI devices (nvidia-container-toolkit), not --gpus.
    containerTool = "podman";
    vgaDeviceFlag = "--device=nvidia.com/gpu=all";
    # Wine on niri (Wayland): EGL is the documented stable path. Experimental
    # Wayland (wineExperimentalWayland = true) is flakey on NVIDIA.
    wineDisableEgl = true;
    wineExperimentalWayland = false;
  };

  environment.systemPackages = with pkgs; [
    xhost # zwift invokes `xhost +local:` to grant the container X11 access
  ];
}