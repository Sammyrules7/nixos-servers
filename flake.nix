{
  description = "NixOS Infrastructure";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
    colmena.url = "github:zhaofengli/colmena";
  };

  outputs = { self, nixpkgs, colmena }: {
    colmena = {
      meta = {
        nixpkgs = import nixpkgs { system = "x86_64-linux"; };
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
