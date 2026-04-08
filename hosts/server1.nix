{
  imports = [ ../lib/default.nix ];
  networking.hostName = "server1";
  deployment.targetHost = "10.0.0.1";
}
