{ config, lib, ... }:

{
  options.features.sysctl = lib.mkEnableOption "Sysctl hardening";

  config = lib.mkIf config.features.sysctl {
    boot.kernel.sysctl = {
      "net.ipv4.tcp_syncookies" = 1;
      "net.ipv4.conf.all.rp_filter" = 1;
      "net.ipv4.conf.default.rp_filter" = 1;
      "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
      "net.ipv4.icmp_ignore_bogus_error_responses" = 1;
      "kernel.dmesg_restrict" = 1;
      "kernel.kptr_restrict" = 2;
    };
  };
}
