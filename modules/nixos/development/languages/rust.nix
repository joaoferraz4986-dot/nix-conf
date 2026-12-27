{ ... }:
{
  flake.nixosModules.developmentRust = { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        rustc cargo rust-analyzer rustfmt clippy
      ];
    };
}
