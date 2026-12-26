{
  description = "Notebook Init flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.xz";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, disko, ... }@inputs:

    {
      nixosConfigurations.Notebook = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inherit inputs;
        };
        modules = [
          disko.nixosModules.disko

          ./disko.nix
          ./hardware.nix

          ({ pkgs, ... }: {
            boot.loader = {
              systemd-boot.enable = true;
              efi.canTouchEfiVariables = true;
            };

            networking = {
              hostName = "Notebook";
              networkmanager.enable = true;
            };

            nix = {
              settings.experimental-features = [
                "nix-command"
                "flakes"
              ];
              channel.enable = false;
            };

            services.openssh.enable = true;

            environment.systemPackages = with pkgs; [
              git
              vim
            ];

            users.users.eden = {
              isNormalUser = true;
              initialPassword = "Snowflake";
              extraGroups = [
                "networkmanager"
                "wheel"
              ];
              openssh.authorizedKeys.keys = [
                "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPyoX1ZlGb9FFtu9Xw8GE8C+GkwExi03xHZ0LSPnD6zw"
              ];
            };

            system.stateVersion = "26.05";
          })
        ];
      };
    };
}
