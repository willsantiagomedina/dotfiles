{ config, pkgs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/.dotfiles";
  link = config.lib.file.mkOutOfStoreSymlink;
in
{
  home.username = "willsantiago";
  home.homeDirectory = "/Users/${config.home.username}";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
  xdg.configFile."home-manager".source = link "${dotfiles}/home-manager";
  xdg.configFile."nix".source = link "${dotfiles}/home-manager/nix";

  # Keep LazyVim's lockfile writable and the existing ~/.config/nvim checkout intact.
  xdg.configFile."nvim-dotfiles".source = link "${dotfiles}/nvim";
  programs.neovim = {
    enable = true;
    sideloadInitLua = true;
    extraPackages = [ pkgs.lua51Packages.luarocks ];
    extraWrapperArgs = [
      "--set-default"
      "NVIM_APPNAME"
      "nvim-dotfiles"
    ];
  };

  home.packages = with pkgs; [
    fd
    fish
    ripgrep
    tree-sitter
  ];
}
