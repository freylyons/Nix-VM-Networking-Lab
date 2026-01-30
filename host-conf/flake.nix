{
  description = "A basic NixOS VM flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    guest.url = "./../guest-conf/";
  };

  outputs = { self, nixpkgs, guest }: 
    let
      system = "x86_64-linux";
      hostname = "nixos-host";
    in 
    {
      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [ ./configuration.nix ];
        specialArgs = {
          inherit guest;
        };
      };
    };
}
