{ pkgs, ... }:

{
  environment = {
    systemPackages = with pkgs; [
      lm_sensors
      radeontop
      powertop
      vulkan-tools
    ];

    variables = {
      AMD_VULKAN_ICD = "RADV";
      RADV_PERFTEST = "nggc";
      LIBVA_DRIVER_NAME = "radeonsi";
      MESA_LOADER_DRIVER_OVERRIDE = "radeonsi";
    };
  };

  hardware.graphics.extraPackages = with pkgs; [
    vulkan-loader
    vulkan-validation-layers
    vulkan-extension-layer
  ];
}
