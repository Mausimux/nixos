{pkgs, ...}: {
	programs.steam = {
		enable = true;
		package = pkgs.steamWithMillennium;
		extraCompatPackages = with pkgs; [
			proton-ge-bin
		];
	};

	environment.systemPackages = with pkgs; [
		prismlauncher
	];
}
