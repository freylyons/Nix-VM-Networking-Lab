{ pkgs, config, ... }:

{
  networking = {
    useDHCP = false;

    nat = {
      enable = true;
      internalInterfaces = [ "lo"] ;
      externalInterfaces = "eth0";
      forwardPorts = [
        {
          sourcePort = 80;
          proto = "tcp";
          destination = "localhost";
        }
      ];
    };

    # set up the interfaces of the vm
    interfaces = {
      eth0.ipv4.addresses = [{
        address = "192.168.100.10"; # explicitly assign an address for this interface
        prefixLength = 24;
      }];
    };

    defaultGateway = "192.168.100.1"; # set the default gateway to the bridge interface (packets leaving the subnet)

    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];
  };

  # nginx smoketest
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
