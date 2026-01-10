{  pkgs, config, ... }:
{
  boot.kernel.sysctl = { "net.ipv4.conf.all.forwarding" = true; };

  networking = {

    # host firewall settings
    firewall = {
      enable = false;
      trustedInterfaces = [ "br0" ];
    };
    
    # configure default route
    # defaultGateway = (builtins.head config.networking.interfaces.eth0.ipv4.addresses).address;
     
    # configure bridges
    bridges = {
      br0.interfaces = [
        # "tap0"
        # "tap1"
      ];
    };

    # configure interfaces
    interfaces = {

      # # ethernet interface
      # eth0.ipv4.addresses = [
      #   {
      #   address = "10.0.2.16";
      #   prefixLength = 24;
      #   }
      # ];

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
      };

      # tap interface for second qemu machine
      tap1 = {
        virtual = true;
      };
    };
  };
}
