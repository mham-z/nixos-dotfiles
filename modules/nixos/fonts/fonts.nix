{pkgs, ...}: {
	fonts.packages = with pkgs; [
		noto-fonts
		noto-fonts-color-emoji
		nerd-fonts.adwaita-mono
		nerd-fonts.symbols-only
		nerd-fonts.noto
		corefonts
	];
	fonts.fontconfig.enable = true;
}