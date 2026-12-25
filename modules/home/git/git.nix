{pkgs, ...}: {
	home.packages = [pkgs.git];

	programs.git = {
		enable = true;
		settings.user = {
			name = "Hamza";
			email = "82454201+mham-z@users.noreply.github.com";
		};
		settings.credential.helper = "${pkgs.gh}/bin/gh auth git-credential";
	};
}