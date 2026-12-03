{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/system
    ../../modules/system/optional
    inputs.nixos-hardware.nixosModules.common-cpu-amd
    inputs.nixos-hardware.nixosModules.common-cpu-amd-pstate
    inputs.nixos-hardware.nixosModules.common-gpu-amd
    inputs.nixos-hardware.nixosModules.common-pc-laptop
    inputs.nixos-hardware.nixosModules.common-pc-laptop-ssd
    ./hardware-tuning.nix
  ];

  networking.hostName = "flex5";

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  system.stateVersion = "26.05";

  # touch/rotation
  # libinput handles the touchscreen and Bluetooth stylus; the accelerometer
  # iio drives auto-rotation
  services.libinput.enable = true;
  hardware.sensor.iio.enable = true;

  # nixos-hardware's common-pc-laptop only defaults TLP on when this is
  # false, so this single line is what hands power management to TLP.
  services.power-profiles-daemon.enable = false;

  modules.optional.storage.enable = true;

  modules = {
    optional = {
      gaming.enable = true;
    };
  };

  home-manager = {
    users.joe = {
      imports = [
        ../../modules/home
        ../../modules/home/optional
      ];

      modules.optional.opencode.enable = true;
    };
  };
}
