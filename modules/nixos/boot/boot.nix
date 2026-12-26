{pkgs, ...}: {
	boot.loader.systemd-boot.enable = true;
	boot.loader.efi.canTouchEfiVariables = true;
	boot.loader.systemd-boot.consoleMode = "1";
	boot.loader.efi.efiSysMountPoint = "/boot";

	boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_12;
	boot.kernel.sysctl."kernel.sysrq" = 502;

	boot.initrd.availableKernelModules = ["uas"];
}