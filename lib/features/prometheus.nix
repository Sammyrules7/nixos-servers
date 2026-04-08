{ config, lib, ... }:

{
  options.features.prometheus = lib.mkEnableOption "Prometheus monitoring" // {
    description = "Whether to enable Prometheus with node_exporter";
  };

  config = lib.mkIf config.features.prometheus {
    services.prometheus = {
      enable = true;
      exporters = {
        node = {
          enable = true;
          port = 9100;
          enabledCollectors = [
            "cpu"
            "diskstats"
            "filesystem"
            "loadavg"
            "meminfo"
            "netdev"
            "netstat"
            "stat"
            "time"
          ];
        };
      };
    };

    networking.firewall.allowedTCPPorts = [ 9100 ];
  };
}
