{ config, pkgs, guest, ... }:
let
  guestHostname = "myVM";
in 
{
  imports = [ ./networking.nix ];
  nix.settings.experimental-features = [ "flakes" "nix-command" ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  system.stateVersion = "24.05";

  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
  
  users = {
    users = {
      frey = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
        initialPassword = "1234";
      };

      scriptRunner = {
        isSystemUser = true;
        group = "scriptRunner";
      };
    };

    groups = {
      scriptRunner = {};
    };
  };
  
  environment.systemPackages = with pkgs; [
    net-tools
    neovim
    guest.nixosConfigurations.${guestHostname}.config.system.build.vm
  ];
}
