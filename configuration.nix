{ pkgs, ... }:

{
  # VS Code Remote SSH compatibility
  imports = [
    ./hardware-configuration.nix
    (builtins.fetchTarball "https://github.com/nix-community/nixos-vscode-server/archive/master.tar.gz")
  ];

  # A.R.I.S - Automated Resource & Infrastructure System
  networking.hostName = "aris";

  # Raspberry Pi 4 bootloader
  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  # System utilities
  environment.systemPackages = with pkgs; [
    git
    curl
    htop
    btop
  ];

  # Main administrator
  users.users.ringo = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "docker"
    ];

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKB53jh1eRNRA1G9pS/TSvzA8/zlMcWOhFuuZ+HhEBNP ringo@ringomar.com"
    ];
  };

  # Recovery administrator
  users.users.nixos = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "docker"
    ];
  };

  services.openssh.enable = true;

  # VS Code Remote SSH compatibility
  services.vscode-server.enable = true;

  # Docker
  virtualisation.docker.enable = true;

  # Nix commands and Flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
}
