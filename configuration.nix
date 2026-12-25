{...}: {
	system.stateVersion = "26.05"; # DO NOT CHANGE

	imports = [
		./hardware-configuration.nix 
		./modules/nixos
	];
	
	users.users.hamza = {
		isNormalUser = true;
		extraGroups = ["wheel" "video" "input"];
	};

	services.flatpak.enable = true;
}