# Michael's NixOS Configuration

Flake-based NixOS + Home Manager config for a single GNOME laptop, themed with Stylix.

## Layout

```txt
flake.nix                 # inputs + nixosConfigurations.laptop
hosts/laptop/
  configuration.nix       # boot, LUKS, hostname; picks the system modules
  hardware-configuration.nix
  nvidia.nix              # PRIME offload, bus IDs for this machine
  home.nix                # Home Manager entry; picks the home modules
modules/
  system/                 # NixOS modules (default.nix imports the shared set);
                          # theming.nix and gpg.nix also set the matching Home Manager options
  home/                   # Home Manager modules, one folder per area
    base/ cli/ dev/ applications/ gnome/
wallpapers/
```

Each folder's `default.nix` imports its files, so hosts import folders
(`../../modules/home/cli`). New module: add the file, list it in that folder's
`default.nix`.

## Usage

```bash
nh os switch            # apply (nh asks for sudo itself)
nh os switch -u --ask   # update inputs, show the diff, confirm
nh os build             # build only
nh os rollback          # back to the previous generation
nh clean all --keep 5   # free disk space now (also runs weekly)
nix fmt                 # format all .nix files
```

GNOME keybindings: [modules/home/gnome/keybindings.nix](./modules/home/gnome/keybindings.nix).

## New host

1. `mkdir hosts/<name>` with `configuration.nix` and `home.nix` (copy the laptop ones).
2. `sudo nixos-generate-config --show-hardware-config > hosts/<name>/hardware-configuration.nix`
3. Add `nixosConfigurations.<name>` to `flake.nix`.

## Commits

[Conventional Commits](https://www.conventionalcommits.org): `type(scope): message`.
The scope is the folder the change lives in; a change that spans several areas
leaves the scope out.

| Scope      | Covers                                                          |
| ---------- | --------------------------------------------------------------- |
| `hosts`    | `hosts/<name>/`: boot, LUKS, GPU, hardware                      |
| `system`   | `modules/system/`: nix settings, services, audio, networking    |
| `security` | GPG/YubiKey, SSH keys, KeePassXC, hardening                     |
| `theme`    | Stylix, Qt, fonts, cursors, `wallpapers/`                       |
| `base`     | `modules/home/base/`: zsh, git, ssh, kitty                      |
| `cli`      | `modules/home/cli/`: tmux, neovim, btop, CLI tools              |
| `dev`      | `modules/home/dev/`: VS Code, languages, direnv                 |
| `apps`     | `modules/home/applications/`: GUI apps, default apps            |
| `gnome`    | `modules/home/gnome/`: extensions, keybindings, dconf           |
| `deps`     | `flake.nix` inputs, `flake.lock`, release upgrades              |
| `repo`     | `dev.nix` hooks, formatter, statix, `.vscode/`, this README     |

Types: `feat`, `fix`, `perf`, `refactor`, `chore`, `docs`, `style`, and
`build` for dependency updates (`build(deps): update flake.lock`).
