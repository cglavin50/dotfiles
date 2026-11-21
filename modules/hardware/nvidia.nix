{
  pkgs,
  config,
  ...
}: {
  # Enable OpenGL
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  # nvidia has no native VA-API driver; without this LIBVA_DRIVER_NAME=nvidia
  # below points at a driver that doesn't exist and hw video decode breaks
  hardware.graphics.extraPackages = [pkgs.nvidia-vaapi-driver];

  # load nvidia driver for Xorg and Wayland
  services.xserver = {
    enable = true;
    videoDrivers = ["nvidia"];
  };

  hardware.nvidia = {
    # modesetting is required
    modesetting.enable = true;

    # open kernel modules: officially supported for Turing+ (RTX 2060 Super)
    # since driver 515, recommended default since ~560. We're on 595.
    open = true;

    # Enable nvidia menu, `nvidia-settings`
    nvidiaSettings = true;

    # without this, the GPU doesn't save/restore VRAM state across suspend
    # and the machine won't wake from sleep (black screen, needs hard reset)
    powerManagement.enable = true;

    # keeps the driver initialized between uses, avoids slow/flaky
    # re-init after idle/suspend
    nvidiaPersistenced = true;

    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  environment.systemPackages = with pkgs; [
    glmark2
    mesa-demos
  ];

  environment.sessionVariables = {
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    LIBVA_DRIVER_NAME = "nvidia";
    # use nvidia-vaapi-driver's direct backend (EGL-based, no VDPAU shim)
    NVD_BACKEND = "direct";
  };
}
