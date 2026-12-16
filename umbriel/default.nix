{ ... }:

{
  imports = [
    ./umbriel.nix
  ];
  home-manager.users.niall.imports = [ ./home.nix ];
}
