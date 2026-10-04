{...}: {
  programs.dank-calendar = {
    enable = true;
    systemd.enable = true; # autostart the dcal daemon with the graphical session
  };
}
