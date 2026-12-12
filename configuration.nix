{ pkgs, ... }:

{
  # VS Code Remote SSH compatibility
  imports = [
    (builtins.fetchTarball "https://github.com/nix-community/nixos-vscode-server/archive/master.tar.gz")
  ];

  # System hostname
  # A.R.I.S - Automated Resource & Infrastructure System
  networking.hostName = "aris";

  environment.systemPackages = with pkgs; [
    git  
    curl 
    htop 
    btop 
  ];

  services.openssh.enable = true;
  services.vscode-server.enable = true;

  # docker  
  virtualisation.docker.enable = true;

  # Nix commands and Flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
}