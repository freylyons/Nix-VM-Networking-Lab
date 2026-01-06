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
      # forwardPorts = [
      #   {
      #     sourcePort = 80;
      #     proto = "tcp";
      #     destination = "localhost";
      #   }
      # ];
    };

    # configure bridges
    bridges = {
      br0.interfaces = [
        "tap0"
        "tap1"
      ];
    };

    # configure interfaces
    interfaces = {

      # ethernet interface
      eth0.ipv4.addresses = [
        {
        address = "10.0.2.16";
        prefixLength = 24;
        }
      ];

      # bridge interface
      br0.ipv4.addresses = [
        {
        address = "192.168.100.1";
        prefixLength = 24;
        }
      ];

      # tap interface for first qemu machine
      tap0 = {
        virtual = true;
        ipv4.addresses = [
          {
            address = "192.168.100.15";
            prefixLength = 24;
          }
        ];
      };

      # tap interface for second qemu machine
      tap1 = {
        virtual = true;
        ipv4.addresses = [
          {
            address = "192.169.100.16";
            prefixLength = 24;
          }
        ];
      };
    };
  };
}
