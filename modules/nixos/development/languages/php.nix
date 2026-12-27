{ ... }:
{
  flake.nixosModules.developmentPhp = { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        php phpPackages.composer
      ];
    };
}
