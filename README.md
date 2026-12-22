# nix-config

Dylan's macOS configuration for Apple silicon Macs. [nix-darwin](https://github.com/nix-darwin/nix-darwin) manages system settings and Homebrew apps. [Home Manager](https://github.com/nix-community/home-manager) configures Zsh, Starship, tmux, Ghostty, Helix, Neovim, and other tools.

![macOS desktop screenshot](desktop.png)

![Second macOS desktop screenshot](desktop2.png)

## Installation

1. If needed, install the Xcode Command Line Tools with `xcode-select --install`. Then install [Nix](https://nixos.org/download/#nix-install-macos) and [Homebrew](https://brew.sh/). Open a new terminal and run `nix --version` and `brew --version` to confirm both commands are available.

2. Clone the repository:

   ```sh
   git clone https://github.com/cyberneticangel/nix-config.git
   cd nix-config
   ```

3. Customize the configuration for your Mac:

   - Set `username` in [`flake.nix`](flake.nix) to your macOS account name (`id -un`).
   - Review the host and computer names in [`hosts/machine/default.nix`](hosts/machine/default.nix). They default to `machine`. You can change them and still use `.#machine` in the command below.
   - Update the Git name and email address in [`modules/home/git.nix`](modules/home/git.nix). Set your SSH signing key path or disable automatic signing. Also check the GitHub SSH key path in [`modules/home/ssh.nix`](modules/home/ssh.nix).

4. Activate the configuration from the repository directory:

   ```sh
   sudo nix --extra-experimental-features 'nix-command flakes' run \
     --inputs-from . nix-darwin#darwin-rebuild -- switch --flake .#machine
   ```

   This also activates Home Manager. If Home Manager needs to replace existing configuration files, it saves copies with the `.backup` extension.

## Applying changes

After editing the configuration, run this from the repository directory:

```sh
sudo darwin-rebuild switch --flake .#machine
```
