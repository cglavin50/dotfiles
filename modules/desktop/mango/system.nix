# NixOS-level mango module: installs the compositor package, wires the
# xdg-desktop-portal backend, and adds the display-manager login entry.
# The config file itself is managed on the home-manager side (see
# default.nix in this directory) via `wayland.windowManager.mango`.
{
  programs.mango.enable = true;
}
