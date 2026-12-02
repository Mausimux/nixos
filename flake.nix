{
	outputs = args: let
		inputs = (import ./.tack) {overrides = args.tackOverrides or {};};

		nixpkgs = inputs.nixpkgs;

		hostname = "nixos";

		lib = nixpkgs.lib;

		autoImportDiscovery = path: {exclude ? ["default.nix"]}: let
			directoryContents = builtins.readDir path;

			filtered =
				lib.filterAttrs (
					name: type:
						!(builtins.elem name exclude)
						&& (
							(lib.hasSuffix ".nix" name)
							|| (type == "directory" && builtins.pathExists (path + "/${name}/default.nix"))
						)
				)
				directoryContents;

			imports = lib.mapAttrsToList (name: _: path + "/${name}") filtered;
		in {
			inherit imports;
		};
	in {
		nixosConfigurations.${hostname} =
			nixpkgs.lib.nixosSystem {
				specialArgs = {
					inherit inputs;
					inherit hostname;
					inherit autoImportDiscovery;
				};
				modules = [
					./configuration.nix
					inputs.hjem.nixosModules.default
				];
			};
		formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.alejandra;
	};
}
