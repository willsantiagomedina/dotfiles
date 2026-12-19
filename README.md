<h1 align="center"><img src="assets/dotfiles.svg" alt="~/.dotfiles" width="100%"></h1>

<p align="center">
  <strong>Home Manager</strong> and <strong>LazyVim</strong> on macOS.<br>
  I use Zsh in my terminal and Fish in Neovim.
</p>

<p align="center">
  <a href="#set-up-home-manager">Mac setup</a> &nbsp;·&nbsp;
  <a href="#try-neovim-on-its-own">Neovim only</a> &nbsp;·&nbsp;
  <a href="#make-changes">Customize</a>
</p>

<p align="center">
  <a href="assets/Screenie3.png"><img src="assets/Screenie3.png" width="32%" alt="Neovim dashboard with the Will Dev header"></a>
  <a href="assets/Screenie1.png"><img src="assets/Screenie1.png" width="32%" alt="File explorer beside the dashboard"></a>
  <a href="assets/Screenie2.png"><img src="assets/Screenie2.png" width="32%" alt="File picker with a config preview"></a>
</p>

<p align="center"><sub><a href="https://github.com/craftzdog/solarized-osaka.nvim">Solarized Osaka</a> · Select a screenshot to enlarge it.</sub></p>

## Set up Home Manager

On an Apple Silicon Mac, install Git and [Nix for macOS](https://nixos.org/download/).
Open a new terminal and clone the repo into the directory the flake expects.

```sh
git clone https://github.com/willsantiagomedina/dotfiles.git ~/.dotfiles
cd ~/.dotfiles/home-manager
```

The flake installs Neovim, Fish, ripgrep, fd, and Tree-sitter. It also makes LuaRocks available inside Neovim.

Before you activate Home Manager, check your username and config paths.

1. If your Mac username differs from `willsantiago`(it will unless you're me), replace it in [flake.nix](home-manager/flake.nix) and [home.nix](home-manager/home.nix). Run `whoami` to check the spelling.
2. If you already use any of the paths below, move them aside first. Home Manager creates links to this checkout.

| Home Manager link | Source |
| --- | --- |
| `~/.config/home-manager` | [home-manager/](home-manager/) |
| `~/.config/nix` | [home-manager/nix/](home-manager/nix/) |
| `~/.config/nvim-dotfiles` | [nvim/](nvim/) |

Build the configuration and activate it as your regular user.

```sh
nix --extra-experimental-features 'nix-command flakes' build \
	".#homeConfigurations.$USER.activationPackage" &&
	./result/activate &&
	unlink ./result
```

Add this to the end of `~/.zshrc`, after any Homebrew setup.

```zsh
if [[ -r "$HOME/.config/home-manager/session.zsh" ]]; then
	source "$HOME/.config/home-manager/session.zsh"
fi
```

Open a new terminal. Run `home-manager generations` to see the active generation,
then run `nvim` to open the dashboard. Let LazyVim finish installing plugins on first launch.

## Try Neovim on its own

You can try this setup without Nix. Use [Neovim](https://neovim.io/) 0.11.2 or newer with LuaJIT,
Git, Fish, ripgrep, fd, Tree-sitter, and a C compiler. A [Nerd Font](https://www.nerdfonts.com/) adds the icons.

Clone the repo into `~/.dotfiles` as shown above. If another setup uses `~/.config/nvim-dotfiles`, move it aside first.

```sh
mkdir -p ~/.config
if [ ! -e ~/.config/nvim-dotfiles ] && [ ! -L ~/.config/nvim-dotfiles ]; then
	ln -s ~/.dotfiles/nvim ~/.config/nvim-dotfiles
fi
NVIM_APPNAME=nvim-dotfiles nvim
```

The `nvim-dotfiles` profile has its own plugins and state. It leaves `~/.config/nvim` untouched.
If you use the Home Manager setup, `nvim` opens this profile by default.
Run `NVIM_APPNAME=nvim nvim` to open your original config.

## Make changes

| To change | Edit | Apply |
| --- | --- | --- |
| Packages and links | [home.nix](home-manager/home.nix) | Run `home-manager switch` |
| Zsh search path | [session.zsh](home-manager/session.zsh) | Open a new terminal |
| Key bindings | [keymaps.lua](nvim/lua/config/keymaps.lua) | Restart Neovim |
| Theme and dashboard | [colorscheme.lua](nvim/lua/plugins/colorscheme.lua) and [ui.lua](nvim/lua/plugins/ui.lua) | Restart Neovim |

I use <kbd>ss</kbd> for a horizontal split and <kbd>sv</kbd> for a vertical split.
Press <kbd>Space</kbd> <kbd>z</kbd> to toggle Zen Mode.

Run `:Lazy` to inspect plugins or `:LazyExtras` to choose language support.
LazyVim writes plugin revisions to [lazy-lock.json](nvim/lazy-lock.json) in this checkout.
