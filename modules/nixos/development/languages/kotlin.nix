{ ... }:
{
  flake.nixosModules.developmentKotlin = { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        jdk21 maven gradle
      ];
    };
}
