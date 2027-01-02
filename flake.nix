{

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      configs = import ./configs.nix;
      theme = import ./theme.nix;
    in
    {
      inherit configs;
      nixosConfigurations.${configs.hostname} = nixpkgs.lib.nixosSystem {
        system = "${configs.system}";
        specialArgs = {
          inherit
            inputs
            configs
            nixpkgs
            theme
            ;
        };
        modules = [ ./nixos ];
      };
    };
}
