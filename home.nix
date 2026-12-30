{ config, pkgs, ... }: {
  home.stateVersion = "26.05";   # set once, never change

  targets.genericLinux.enable = true;  # helps on non-NixOS distros

  imports = [
    ./packages.nix # global package list
    ./xdg-config # common package configs
  ];

  programs.bash.enable = true;
  programs.home-manager.enable = true;

  fonts.fontconfig.enable = true; # allow packages to use/configure additional fonts

  home.sessionVariables = {
    EDITOR = "nvim";
  };
}
