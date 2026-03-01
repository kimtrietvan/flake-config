{ 
  description = "Nixos config of Dinh Truong";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = {self, nixpkgs, nixpkgs-unstable,...}: {
    
    nixosConfigurations = {
      truongimac = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [./truongimac/hostname.nix ./truongimac/gpu-driver.nix ./truongimac/hardware-configuration.nix ./truongimac/wifi.nix ./truongimac/audio.nix ./configuration.nix ];
      };
    };
  };

  
}
