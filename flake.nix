{

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      configs = import ./configs.nix;
    in
    {
      inherit configs;
      nixosConfigurations.${configs.hostname} = nixpkgs.lib.nixosSystem {
        system = "${configs.system}";
        specialArgs = { inherit inputs configs nixpkgs; };
        moduels = [ ./nixos ];
      };
    };
}
