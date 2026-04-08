{ config, lib, ... }:

{
  options.features.nix = lib.mkEnableOption "Nix";

  config = lib.mkIf config.features.nix {
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
  };
}
