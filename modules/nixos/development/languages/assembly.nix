{ ... }:
{
  flake.nixosModules.developmentAssembly = { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        binutils llvm clang clang-tools gdb lldb
      ];
    };
}
