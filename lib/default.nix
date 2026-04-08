{
  imports = [
    ./features/nix.nix
    ./features/openssh.nix
    ./features/sudo.nix
    ./features/user.nix
    ./features/network.nix
  ];

  features = {
    nix = true;
    openssh = true;
    sudo = true;
    user = true;
    network = true;
    # Disabled for now
    zram = false;
    fail2ban = false;
    chrony = false;
    i18n = false;
    logrotate = false;
    hardware = false;
    sysctl = false;
    k3s = false;
    prometheus = false;
  };
}
