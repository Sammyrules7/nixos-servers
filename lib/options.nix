{ lib }:

lib.mkOption {
  type = lib.types.attrsOf lib.types.bool;
  default = {
    nix = true;
    openssh = true;
    sudo = true;
    user = true;
    network = true;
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
  description = "Feature flags";
}
