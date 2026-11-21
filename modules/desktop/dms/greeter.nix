{inputs, ...}: {
  imports = [
    inputs.dank-greeter.nixosModules.default
  ];

  programs.dms-greeter = {
    enable = true;
    compositor.name = "mango";
    # Without this, dms-greeter execs bare `mango -s …` (no -c flag).
    # Mango then falls back to its own lookup ($HOME/.config/mango/config.conf,
    # then /etc/mango/config.conf), but the greetd session's $HOME is the
    # greeter system user's, not /home/cooper, and this flake never installs
    # anything to /etc/mango — so it fails with "does not exist". Passing the
    # same config explicitly avoids depending on the greeter's HOME.
    compositor.customConfig = builtins.readFile ../mango/config.conf;
    configHome = "/home/cooper";
  };
}
