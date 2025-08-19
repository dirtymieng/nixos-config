{
  description = "mi flirst frake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ...}@inputs: 
  let
    systemSettings = {
      system = "x86_64-linux";
      hostname = "chinkpad";
      locale = "en_NZ.UTF-8";
      timezone = "Pacific/Auckland";
    };
    userSettings = {
      username = "dirtymieng";
      name = "Sam Bui";
      email = "dirtymieng@gmail.com";
    };
  in { 
    nixosConfigurations = {
      ${systemSettings.hostname} = nixpkgs.lib.nixosSystem {
        system = systemSettings.system;
        modules = [
            (./. + "/hosts" + ("/" + systemSettings.hostname) + "/configuration.nix")
        ];
        specialArgs = {
          inherit systemSettings;
          inherit userSettings;
          inherit inputs;
        };
      };
    };
  };
}
