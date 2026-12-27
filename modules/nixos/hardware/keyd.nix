{
  flake.nixosModules.keyd = { ... }: {
    services.keyd = {
      enable = true;

      keyboards.default = {
        # Match only the external Aitek Delta TM6101 (0603:9800).
        ids = [
          "0603:9800:1458f7e7"
          "0603:9800:b87f5e17"
        ];

        settings = {
          main = { };

          "control:C" = {
            h = "left";
            j = "down";
            k = "up";
            l = "right";
            "1" = "f1";
            "2" = "f2";
            "3" = "f3";
            "4" = "f4";
            "5" = "f5";
            "6" = "f6";
            "7" = "f7";
            "8" = "f8";
            "9" = "f9";
            "0" = "f10";
            # Ctrl+; -> / and Ctrl+Shift+; -> ? on 60% br-abnt2 layout.
            "semicolon" = "slash";
          };

          "control+shift" = {
            "semicolon" = "S-slash";
          };
        };
      };
    };
  };
}
