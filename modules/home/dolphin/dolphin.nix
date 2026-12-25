{pkgs, lib, ...}: {
	home.packages = with pkgs; [
		kdePackages.dolphin
		kdePackages.dolphin-plugins
		kdePackages.baloo
		kdePackages.kservice
		kdePackages.kde-cli-tools
		kdePackages.kio-extras
	];

	home.activation.regenerateSycoca = lib.hm.dag.entryAfter ["linkGeneration"] ''
		run ${pkgs.kdePackages.kservice}/bin/kbuildsycoca6 --noincremental
	'';
}