{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    myVMconf.url = "./../host-conf";
  };

  outputs = { self, nixpkgs, myVMconf }: 
    let
      system = "x86_64-linux";
      hostname = "nixos-host";
    in
    {

    packages.${system} = {
      ${hostname} = myVMconf.nixosConfigurations.${hostname}.config.system.build.vm;
      default = self.packages.${system}.${hostname};
    };
  };
}
