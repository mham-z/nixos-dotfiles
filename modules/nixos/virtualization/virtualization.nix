{pkgs, ...}: {
	environment.systemPackages = with pkgs; [
		podman-compose
	];
	
	virtualisation.podman = {
		enable = true;
		defaultNetwork.settings.dns_enabled = true;
	};

	virtualisation.libvirtd = {
		enable = true;
		qemu.vhostUserPackages = with pkgs; [virtiofsd];
	};
	programs.virt-manager.enable = true;

	virtualisation.waydroid = {
		enable = true;
		package = pkgs.waydroid-nftables;
	};

	users.users.hamza.extraGroups = ["libvirtd"];
}