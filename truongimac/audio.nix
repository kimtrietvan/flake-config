{ config, lib, pkgs, ... }:
{
  services.pulseaudio.enable = false;
  # OR
  # hardware.asahi.enable = true;
  # hardware.asahi.setupAsahiSound = true;
  # security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    jack.enable = true;
    wireplumber.enable = true;
  };


}
