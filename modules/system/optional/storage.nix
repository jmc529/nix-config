{ config, lib, pkgs, ... }:

let
  cfg = config.modules.optional.storage;
in
{
  options.modules.optional.storage = {
    enable = lib.mkEnableOption "Storage power management and drive health monitoring";

    # Drives for smartd to watch. These must be concrete device paths:
    # smartd resolves each one during evaluation, so globs like
    # /dev/nvme*n* are rejected in pure eval mode. Device names are also
    # per-host and can reorder between boots, which is why this stays an
    # empty default here and each host lists the drives it actually has.
    # Prefer stable /dev/disk/by-id paths over /dev/nvme0n1.
    #
    #   sudo ls -l /dev/disk/by-id/ | grep nvme
    devices = lib.mkOption {
      type = lib.types.listOf (
        lib.types.submodule {
          options = {
            device = lib.mkOption {
              type = lib.types.str;
              description = "Device to monitor, e.g. /dev/disk/by-id/nvme-Samsung_SSD_860_EVT1_S3Z2NB0K123456.";
            };
            options = lib.mkOption {
              type = lib.types.str;
              default = "";
              description = "Extra smartd options for this device.";
            };
          };
        }
      );
      default = [ ];
      example = [
        {
          device = "/dev/disk/by-id/nvme-Samsung_SSD_860_EVT1_S3Z2NB0K123456";
        }
      ];
      description = "Devices that smartd should monitor.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.smartmontools
      pkgs.nvme-cli
    ];

    #   sudo smartctl -a /dev/sda        # full SMART report
    #   sudo smartctl -H /dev/sda        # just pass/fail health summary
    #   sudo smartctl -t short /dev/sda  # run a short self-test
    #
    #   sudo nvme list                    # list all NVMe devices
    #   sudo nvme smart-log /dev/nvme0    # health/wear: temp, spare %, media errors
    services.smartd = {
      enable = true;
      inherit (cfg) devices;
      notifications.wall.enable = true;
    };

    services.udev.extraRules = ''
      # Let NVMe and SATA disks drop their runtime power states when idle
      # instead of spinning up on every access.
      ACTION=="add|change", KERNEL=="nvme[0-9]*", ATTR{power/control}="auto"
      ACTION=="add|change", KERNEL=="sd[a-z]", ATTR{power/control}="auto"

      # Defer block scheduling decisions to the device itself; the default
      # none/mq-deadline schedulers add latency for no benefit on NVMe.
      ACTION=="add|change", KERNEL=="nvme[0-9]n[0-9]", ATTR{queue/scheduler}="none"

      # Same idea for the GPU runtime PM interface.
      ACTION=="change", SUBSYSTEM=="drm", ATTR{power_control}="auto"
    '';
  };
}
