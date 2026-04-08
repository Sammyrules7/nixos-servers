{
  description = "NixOS Infrastructure";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
    colmena.url = "github:zhaofengli/colmena";
  };

  outputs = { self, nixpkgs, colmena }:
    let
      pkgs = import nixpkgs { system = "x86_64-linux"; };
      lib = nixpkgs.lib;
    in
    {
      nixosConfigurations = {
        server1 = lib.nixosSystem {
          modules = [ ./hosts/server1.nix ];
        };
        server2 = lib.nixosSystem {
          modules = [ ./hosts/server2.nix ];
        };
        server3 = lib.nixosSystem {
          modules = [ ./hosts/server3.nix ];
        };
        server4 = lib.nixosSystem {
          modules = [ ./hosts/server4.nix ];
        };
      };

      colmena = {
        meta = {
          nixpkgs = pkgs;
        };

        deploy = {
          sshUser = "root";
        };

        perHost = {
          server1 = import ./hosts/server1.nix;
          server2 = import ./hosts/server2.nix;
          server3 = import ./hosts/server3.nix;
          server4 = import ./hosts/server4.nix;
        };
      };
    };
}
