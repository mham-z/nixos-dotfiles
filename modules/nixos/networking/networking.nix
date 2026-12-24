{config, ...}: {
	services.openssh.enable = true;
	services.openssh.openFirewall = true; 

	services.tailscale.enable = true;
	systemd.services.tailscaled.serviceConfig.Environment = [ 
		"TS_DEBUG_FIREWALL_MODE=nftables" 
	];

	networking.nftables.enable = true;
	networking.firewall.allowedTCPPorts = [5900];
	networking.firewall.allowedUDPPorts = [config.services.tailscale.port];
	networking.firewall.trustedInterfaces = [
		"virbr0"
		"podman0"
		config.services.tailscale.interfaceName
	];
	networking.firewall.checkReversePath = "loose";

	systemd.network.wait-online.enable = false; 
	boot.initrd.systemd.network.wait-online.enable = false;

	services.mullvad-vpn.enable = true;
	services.resolved.enable = true;
}