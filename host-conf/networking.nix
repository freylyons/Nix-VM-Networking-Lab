{  pkgs, config, ... }:
{
  boot.kernel.sysctl = { "net.ipv4.conf.all.forwarding" = true; };

  networking = {

    # host firewall settings
    firewall = {
      enable = true;
      trustedInterfaces = [ "br0" ];
    };
    
    # turn the host into a router for traffic wanting to leave the linux bridge at br0
    nat = {
      enable = true;
      externalInterface = "enp1s0";
      internalInterfaces = [ "br0" ];
    };

    # open no ports/attach no interfaces to the bridge by default
    bridges = {
      br0.interfaces = [];
    };

    interfaces = {
      br0.ipv4.addresses = [{
        address = "192.168.100.1";
        prefixLength = 24;
      }];
    };

  };

}
