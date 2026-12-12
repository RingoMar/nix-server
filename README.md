# RASPI Nixos Server

ARIS dev server

# Server Info

Raspberry Pi 4 - 4GB

# Sudo Commands

`sudo nixos-generate-config`
`sudo nixos-rebuild switch`

# Help

`systemctl --user enable --now auto-fix-vscode-server.service` - For after rebuild / cold start

`systemctl status docker`

`Get-Content $env:USERPROFILE\.ssh\id_ed25519.pub` Windows ssh key

# dprint

To format files, need nodejs

> `npx dprint fmt configuration.nix`
