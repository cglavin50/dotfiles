{pkgs, ...}: {
  programs.niri = {
    enable = true;
    package = pkgs.niri; # nixpkgs-cached build; tracks upstream releases directly instead of niri-flake's lagging niri-stable ref
  };

  # enforce wayland use
  environment.sessionVariables = {
    GDK_BACKEND = "wayland";
    MOZ_ENABLE_WAYLAND = "1";
  };

  environment.systemPackages = with pkgs; [
    xwayland-satellite
  ];
}
