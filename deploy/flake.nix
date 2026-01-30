{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    deploy-rs.url = "github:serokell/deploy-rs";
    myVMconf.url = "../host-conf";
    guestVMconf.url = "../guest-conf"; 
  };

  outputs = { self, nixpkgs, myVMconf, guestVMconf, deploy-rs }: 
    let
      system = "x86_64-linux";
      hostname = "nixos-host";
      pkgs = import nixpkgs { inherit system; };
      deployPkgs = import nixpkgs {
        inherit system;
        overlays = [
          deploy-rs.overlay (self: super: { deploy-rs = { inherit (pkgs) deploy-rs; lib = super.deploy-rs.lib; }; })
        ];
      };
    in {

    packages.${system} = {
      ${hostname} = myVMconf.nixosConfigurations.${hostname}.config.system.build.vm;
      default = self.packages.${system}.${hostname};
    };

    deploy.nodes.VM1.profiles.system = {
      user = "root";
      path = deployPkgs.deploy-rs.lib.activate.nixos guestVMconf.nixosConfigurations.default;
    };
  };
}
