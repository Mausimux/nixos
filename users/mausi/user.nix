{...}: {
	users.users.mausi = {
		isNormalUser = true;
		extraGroups = [
			"networkmanager"
			"wheel"
		];
	};

	hjem.users.mausi.xdg.config.files = {
		"hypr".source = ./hypr;
		"quickshell".source = ./quickshell;
	};
}
