{pkgs, ...}: {
	environment.systemPackages = [pkgs.keyd];

	services.keyd = {
		enable = true;
		keyboards = {
			default = {
				ids = ["*"];
				settings.main.capslock = "layer(meta)";
			};
		};
	};
	systemd.services.keyd.serviceConfig.CapabilityBoundingSet = ["CAP_SETGID"];

	users.groups.keyd = {};
	users.users.hamza.extraGroups = ["keyd"];
}