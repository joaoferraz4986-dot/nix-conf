{ self, ... }: {
  flake.nixosModules.latitudeConfiguration = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.latitudeHardware
      self.nixosModules.corePackages
      self.nixosModules.greeter
      self.nixosModules.desktop-portals
      self.nixosModules.flatpak
      self.nixosModules.keyd
      self.nixosModules.system-hardening
    ];

    # Boot
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.loader.systemd-boot.configurationLimit = 10;
    boot.kernelPackages = pkgs.linuxPackages_zen;

    # Network
    networking.hostName = "latitude";
    networking.networkmanager = {
      enable = true;
      # Disable Wi-Fi power saving for iwlwifi stability.
      wifi.powersave = false;
    };

    desktop.profile.compositor = "niri";

    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings.General.Experimental = true;
    };
    # Locale
    time.timeZone = "America/Sao_Paulo";
    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_COLLATE = "en_US.UTF-8";
      LC_CTYPE = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MESSAGES = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
    services.tlp.enable = false;
    services.thermald.enable = true;

    services.upower.enable = true;

    services.power-profiles-daemon.enable = true;

    programs.gamemode = {
      enable = true;
      enableRenice = false;
      settings.general = {
        desiredgov = "performance";
        inhibit_screensaver = 1;
      };
      settings.cpu = {
        governor = "performance";
        min_freq = "0";
        max_freq = "0";
        boost = "1";
      };
      settings.gpu = {
        amd = "1";
        nvidia = "1";
        intel = "1";
      };
    };

    # MTM-1106/T501 tablet driver.
    services."mtm1106-mode" = {
      enable = true;
      mode = "daemon";
      profile = "digimend";
      autoStart = true;
      environment.MTM1106_CONTACT_THRESHOLD = "500";
    };

    # User
    users.users."livara" = {
      isNormalUser = true;
      description = "Livara";
      extraGroups = [ "networkmanager" "wheel" "video" "audio" ];
      shell = pkgs.zsh;
    };
    programs.zsh.enable = true;


    system.stateVersion = "26.05";
  };
}
