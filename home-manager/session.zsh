# Login shells can reach this file before macOS loads /etc/zshrc.
if [[ -r /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]]; then
  source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
fi

# Prefer Home Manager tools even when Homebrew initialized first.
if [[ -r "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh" ]]; then
  source "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"
  path=("$HOME/.nix-profile/bin" "${(@)path:#$HOME/.nix-profile/bin}")
fi
