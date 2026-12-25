{pkgs, ...}: {
	programs.steam = {
		enable = true;
	
		extraCompatPackages = with pkgs; [
			proton-ge-bin
		];
	
		remotePlay.openFirewall = true;
		dedicatedServer.openFirewall = true;
		localNetworkGameTransfers.openFirewall = true;
	};
	
	hardware.steam-hardware.enable = true;
}