{  pkgs, config, ... }:
{
  boot.kernel.sysctl = { "net.ipv4.conf.all.forwarding" = true; };

  networking = {

    # host firewall settings
    firewall = {
      enable = false;
      trustedInterfaces = [ "br0" ];
    };
    
    # turn the host into a router for traffic wanting to leave the linux bridge at br0
    nat = {
      enable = true;
      externalInterface = "eth0";
      internalInterfaces = [ "br0" ];
      forwardPorts = [
        {
          sourcePort = 80;
          proto = "tcp";
          destination = "localhost";
        }
      ];
    };

    # open no ports/attach no interfaces to the bridge by default
    bridges = {
      br0.interfaces = [];
    };

    interfaces = {
      # ethernet interface
      eth0.ipv4.addresses = [{
        address = "10.0.2.16";
        prefixLength = 24;
      }];

      # bridge interface
      br0.ipv4.addresses = [{
        address = "192.168.100.1";
        prefixLength = 24;
      }];

      # tap interface for qemu
      tap0 = {
        virtual = true;
      };
    };
  };

  # configure systemd service to bring up the tap0 vdev for qemu on startup
  # WIP
  systemd.services.tap0-setup = {
    description = "Attach the tap0 vdev for qemu to the br0 bridge";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = ''
        ip tuntap add dev tap0 mode tap user qemu
        ip link set tap0 up
        ip link set tap0 master br0
      '';
      ExecStop = ''
        ip link del tap0
      '';
    };
  };

  # nginx smoke test
  # WIP
  services.nginx = {
    enable = true;
    virtualHosts.localhost = {
      locations."/" = {
        return = "200 '<html><body>It works</body></html>'";
        extraConfig = ''
          default_type text/html;
        '';
      };
    };
  };
  networking.firewall.allowedTCPPorts = [ 80 ];
}
