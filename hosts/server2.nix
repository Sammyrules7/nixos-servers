{
  imports = [ ../lib/default.nix ];
  networking.hostName = "server2";
  deployment.targetHost = "192.168.1.14";
} # Nuc
