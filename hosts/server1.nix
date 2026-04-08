{
  imports = [ ../lib/default.nix ];
  networking.hostName = "server1";
  nixpkgs.hostPlatform = "x86_64-linux";
  system.stateVersion = "24.11";
} # New kenedy one
