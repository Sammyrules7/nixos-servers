{ config, lib, ... }:

{
  options.features.k3s = lib.mkEnableOption "k3s" // {
    description = "Whether to enable k3s Kubernetes distribution";
  };

  config = lib.mkIf config.features.k3s {
    services.k3s = {
      enable = true;
      package = lib.mkDefault config.services.k3s.package;
      role = lib.mkDefault "server";
      tlsSans = lib.mkDefault [];
      extraFlags = lib.mkDefault [
        "--disable=traefik"
        "--disable= servicelb"
        "--disable= local-storage"
      ];
    };

    networking.firewall.allowedTCPPorts = [
      6443 # API server
      10250 # kubelet metrics
      10248 # kubelet healthz
      10249 # kubelet metrics
    ];

    networking.firewall.allowedUDPPorts = [
      8472 # Flannel/VXLAN
      51820 # WireGuard
    ];
  };
}
