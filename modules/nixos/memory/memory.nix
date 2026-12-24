{...}: {
	systemd.oomd = {
		enable = true;
		enableRootSlice = true;
		enableSystemSlice = true;
		enableUserSlices = true;
	};

	zramSwap = {
		enable = true;
		memoryPercent = 50;
	};

	swapDevices = [{
		device = "/swapfile";
		size = 16 * 1024;
	}];
}