# hosts/workstation/host.nix
{ config, pkgs, inputs, ... }: {

  imports = [

    ./hardware-configuration.nix
#    ../../modules/common.nix
#    ../../modules/desktop.nix

  ];

  # 1. Identity & Architecture
  networking.hostName = "c-b51nix";
  nixpkgs.hostPlatform = "x86_64-linux";

  # 2. Bootloader (often machine-specific: UEFI vs. BIOS)
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # 3. Host-specific overrides or packages
  environment.systemPackages = with pkgs; [



  ];

  # 4. State version (never change after initial install)
  system.stateVersion = "26.11";

}
