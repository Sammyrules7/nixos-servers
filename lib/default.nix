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
  };
}
