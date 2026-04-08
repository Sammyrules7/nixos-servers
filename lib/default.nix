{
  imports = [
    ./features/nix.nix
    ./features/openssh.nix
    ./features/sudo.nix
    ./features/user.nix
    ./features/zram.nix
    ./features/fail2ban.nix
    ./features/chrony.nix
    ./features/i18n.nix
    ./features/logrotate.nix
    ./features/hardware.nix
    ./features/sysctl.nix
    ./features/network.nix
    ./features/k3s.nix
    ./features/prometheus.nix
  ];

  features = {
    nix = true;
    openssh = true;
    sudo = true;
    user = true;
    zram = true;
    fail2ban = true;
    chrony = true;
    i18n = true;
    logrotate = true;
    hardware = true;
    sysctl = true;
    network = true;
    k3s = false;
    prometheus = false;
  };
}
