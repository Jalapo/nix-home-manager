{ config, pkgs, ... }: {
  home.stateVersion = "26.05";   # set once, never change

  targets.genericLinux.enable = true;  # helps on non-NixOS distros

  imports = [ ./packages.nix ]; # global package list

  xdg.configFile."fish/conf.d/fzf.fish".source = ./fish/fzf.fish;

  programs.bash.enable = true;
  programs.home-manager.enable = true;
}
