# home-manager module for mango, provided by `inputs.mangowm.hmModules.mango`
# (see hosts/common.nix sharedModules). Manages ~/.config/mango/config.conf
# declaratively via xdg.configFile - mango only reads/watches this file for
# hot-reload, it never writes back to it, so a read-only nix-store symlink
# is safe.
#
# Previously nothing generated this file at all: the NixOS module
# (system.nix) only installs the mango binary/portal, and upstream's
# packaging only ships its default config to $out/etc/mango (inside the
# nix store, never to /etc/mango) - so mango always fell back to its
# compiled-in defaults, which have no keybindings beyond VT-switching.
{pkgs, ...}: {
  wayland.windowManager.mango = {
    enable = true;

    # NOTE: DankMaterialShell writes ~/.config/mango/dms/{colors,layout,windowrules}.conf
    # at runtime (matugen templates), but those use DreamMaoMao/MangoWC's
    # original key names (bordercolor, gappih, windowrule, ...). This flake's
    # mango input (github:mangowm/mango) is a fork that renamed every key
    # (border_color, gap_inner_horizontal, window_rule, ...) with no legacy
    # aliases, so sourcing those fragments only produces "Unknown keyword"
    # errors on every reload - deliberately not `source_optional`'d here.
    #
    # Upstream's assets/config.conf (the file Arch/etc. install to
    # /etc/mango/config.conf) with `foot` swapped for `kitty` (installed
    # here; foot isn't), plus our own monitor/cursor/keybind/autostart
    # additions mirroring the niri config (see modules/desktop/niri).
    # Validated at build time by the hm module (`mango -c $out -p`).
    extraConfig = builtins.readFile ./config.conf;
  };

  # Bibata-Modern-Ice cursor theme referenced via XCURSOR_THEME in config.conf,
  # same theme used by the niri config.
  home.packages = [pkgs.bibata-cursors];
}
