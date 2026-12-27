{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    HyprQuickFrame.url = "github:Ronin-CK/HyprQuickFrame";
    HyprQuickFrame.inputs.nixpkgs.follows = "nixpkgs";
    t3code-nix.url = "github:swsammy/t3code-nix";
    delta.url = "github:zed-industries/delta-nix";
    delta.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations.nixos-btw = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [ ./configuration.nix ];
    };
    # Alias so `nixos-rebuild` works when hostname attr differs
    nixosConfigurations.nixos = self.nixosConfigurations.nixos-btw;
  };
}
