{ ... }: {
  services.forticlient = {
    enable = true;
    # Unlock gnome-keyring on graphical login so FortiClient can save credentials.
    # Covers TTY login plus the configured display managers (cosmic-greeter, gdm).
    gnomeKeyring.pamServices = [ "login" "cosmic-greeter" "gdm-password" ];
    trayAutostart = false;
  };
  systemd.services.forticlient.wantedBy = [ ];
}
