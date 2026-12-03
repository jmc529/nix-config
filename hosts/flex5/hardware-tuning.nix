_: {
  services = {
    # tlp-pd keeps the Plasma power profile switcher working; it speaks the
    # same D-Bus API that power-profiles-daemon used to.
    tlp = {
      pd.enable = true;

      settings = {
        # Activate amd-pstate rather than acpi-cpufreq. The kernel is new
        # enough that TLP can switch at runtime; common-cpu-amd-pstate also
        # sets it at boot for anything that reads it before TLP starts.
        CPU_DRIVER_OPMODE_ON_AC = "active";
        CPU_DRIVER_OPMODE_ON_BAT = "active";
        CPU_DRIVER_OPMODE_ON_SAV = "active";

        # This laptop exposes ACPI platform profiles:
        #   low-power, balanced, performance
        # which is what the IdeaPad calls its thermal/fan modes. On AC let it
        # boost; on battery back off; the manual power-saver profile is the
        # quietest option.
        PLATFORM_PROFILE_ON_AC = "performance";
        PLATFORM_PROFILE_ON_BAT = "balanced";
        PLATFORM_PROFILE_ON_SAV = "low-power";

        # Boost freely on AC and battery, but stop boosting in power-save.
        CPU_BOOST_ON_AC = "1";
        CPU_BOOST_ON_BAT = "1";
        CPU_BOOST_ON_SAV = "0";

        # Save radio power on battery; leave it alone on AC so latency and
        # roaming stay good while plugged in.
        WIFI_PWR_ON_AC = "off";
        WIFI_PWR_ON_BAT = "on";

        # Let the audio codec drop to a low-power state when nothing is
        # playing. The controller setting is what makes it apply to the
        # actual sound hardware rather than just the codec.
        SOUND_POWER_SAVE_ON_AC = "1";
        SOUND_POWER_SAVE_ON_BAT = "1";
        SOUND_POWER_SAVE_CONTROLLER = "Y";
      };
    };
  };


  # Known firmware bug on this model: with BIOS older than eecn25ww and the
  # OneKeyBattery setting enabled in the firmware, the machine can fail to
  # power on. Nix has no option for it, since it lives entirely in the BIOS.
  # Fix: disable OneKeyBattery, or update to eecn25ww or newer.
  #
  # Also note: fwupd does not officially support this device, and BIOS updates
  # need a manual, risky procedure rather than fwupdmgr.
}
