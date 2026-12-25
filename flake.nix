{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    HyprQuickFrame.url = "github:Ronin-CK/HyprQuickFrame";
    HyprQuickFrame.inputs.nixpkgs.follows = "nixpkgs";
    t3code-nix.url = "github:swsammy/t3code-nix";
  };

  outputs = { nixpkgs, ... }@inputs: {
    nixosConfigurations.nixos-btw = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [ ./configuration.nix ];
    };
  };
}
