{config, pkgs, ...}: {
	networking.networkmanager.enable = true;
	networking.nftables.enable = true;

	networking.firewall = {
		allowedTCPPorts = [5900];
		allowedUDPPorts = [config.services.tailscale.port];
		trustedInterfaces = [
			"virbr0"
			"podman0"
			config.services.tailscale.interfaceName
		];
		checkReversePath = "loose";
	};
	services.resolved.enable = true;
	systemd.network.wait-online.enable = false; 
	boot.initrd.systemd.network.wait-online.enable = false;

	time.timeZone = "Asia/Karachi";

	services.openssh.enable = true;
	services.openssh.openFirewall = true;

	programs.mtr.enable = true;
	programs.localsend.enable = true;

	services.tailscale.enable = true;
	services.mullvad-vpn.enable = true;

	hardware.bluetooth.enable = true;
	hardware.bluetooth.powerOnBoot = true;

	services.avahi = {
		enable = true;
		nssmdns4 = true;
		openFirewall = true;
	};

	environment.systemPackages = with pkgs; [
		wget
		dnsmasq
	];
}