{...}: {
	services.dbus.enable = true;
	services.libinput.enable = true;
	security.polkit.enable = true;
	
	services.seatd.enable = true;
	
	services.tuned.enable = true;
	services.tuned.ppdSupport = true;
	
	services.udisks2.enable = true;
	services.gvfs.enable = true;
	
	services.gnome.gnome-keyring.enable = true;
	
	services.pipewire = {
		enable = true;
		pulse.enable = true;
	};

	programs.gnupg.agent = {
		enable = true;
		enableSSHSupport = true;
	};

	hardware.opentabletdriver.enable = true;
	hardware.opentabletdriver.daemon.enable = true;
}