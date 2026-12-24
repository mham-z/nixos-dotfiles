{...}: {
	documentation.enable = true;

	nix.settings = {
		experimental-features = ["nix-command" "flakes" "dynamic-derivations"];
		auto-optimise-store = true;
	};

	nix.gc = {
		automatic = true;
		dates = "weekly";
		options = "--delete-older-than 30d";
	};

	environment.sessionVariables = {
		NIXPKGS_ALLOW_UNFREE = "1";
	};
}