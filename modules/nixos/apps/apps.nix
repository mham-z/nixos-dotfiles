{pkgs, ...}: {
	environment.systemPackages = with pkgs; [
		lm_sensors
		pciutils
		powertop
		jq
		libqalculate
		htop
		lsof
		aria2
		python3
		uv
		psmisc
		tree

		chromium
		ghidra
		lmstudio

		desktop-file-utils
		wlock

		SDL2
		hidapi
		antimicrox
	];

	programs.obs-studio = {
		enable = true;
		package = (pkgs.obs-studio.override {
			cudaSupport = true;
		});
	};

	security.wrappers.wlock = {
		enable = true;
		owner = "root";
		group = "root";
		setuid = true;
		setgid = false;
		source = "${pkgs.wlock}/bin/wlock";
	};

	security.sudo.extraConfig = ''
		Defaults passprompt="sudo: authenticating for user %u: "
	'';

	environment.etc."xdg/menus/applications.menu".source = 
		"${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

	programs.tmux.enable = true;
	programs.screen.enable = true;

	programs.nix-ld.enable = true;

	programs.dconf.enable = true;
	programs.kdeconnect.enable = true;
}