{pkgs, ...}: {
	home.packages = with pkgs; [
		udiskie
		alarm-clock-applet
	];

	services.udiskie = {
		enable = true;
		automount = true;
		tray = "always";
	};

	services.cliphist.enable = true;

	programs.nix-your-shell = {
		enable = true;
		enableZshIntegration = true;
		nix-output-monitor.enable = true;
	};
}