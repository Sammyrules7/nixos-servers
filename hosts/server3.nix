{
  imports = [ ../lib/default.nix ];
  networking.hostName = "server3";
  deployment.targetHost = "192.168.1.15";
} # Nuc
