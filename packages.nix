{ pkgs, ... }: {
  home.packages = with pkgs; [
        bind
        mtr
        net-tools
        traceroute
        nmap
        wezterm
        fio
        mdcat
	fish
	fzf
	neovim
	hyprland
  ];
}
