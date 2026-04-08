{
  imports = [ ../lib/default.nix ];
  networking.hostName = "server2";
  deployment.targetHost = "10.0.0.2";
}
