# anker-launcher-flake

[Anker Launcher](https://ankergames.net/launcher), the official AnkerGames
desktop client, packaged from the upstream Tauri AppImage so the bundled
WebKitGTK runtime and helpers (`aria2c`, `ludusavi`) work out of the box.

- Upstream: https://ankergames.net/launcher
- AppImage: `AnkerLauncher-0.1.34-x86_64.AppImage`
- Binary: `anker-launcher` (with `.desktop` launcher + icons)
- Platform: `x86_64-linux`
- License: proprietary (unfree)

## Try it

```bash
NIXPKGS_ALLOW_UNFREE=1 nix run github:Matko802/anker-launcher-flake --impure
```

## Use in a NixOS flake

```nix
# flake.nix inputs
anker-launcher = {
  url = "github:Matko802/anker-launcher-flake";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

```nix
# overlay
nixpkgs.overlays = [ inputs.anker-launcher.overlays.default ];

# install
environment.systemPackages = [ pkgs.anker-launcher ];
```

Requires `nixpkgs.config.allowUnfree = true;` (the launcher is proprietary).

## Updates

`update.sh` scrapes the current AppImage URL from
https://ankergames.net/launcher, prefetches it and bumps `version`/`hash`
in `package.nix`.

The [update workflow](.github/workflows/update.yml) runs it every day at
04:17 UTC (and on demand from the Actions tab), then commits and pushes
any change.

Run it manually with:

```bash
./update.sh
```
