{ config, lib, pkgs, ... }:
{
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  hardware.opengl = {
    enable = true;
    driSupport32Bit = true;
  };
  # services.xserver.videoDrivers = ["nouveau"];
  # boot.blacklistedKernelModules = ["nvidia" "nvidia_uvm" "nvidia_modeset" "nvidia_drm"];
  # boot.kernelParams = ["nouveau.noaccel=0"];
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
  # Quan trọng: iMac 2013 cần bản 470 (Kepler)
    package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
  
    modesetting.enable = true;
    powerManagement.enable = false; # Tắt nếu gặp lỗi khi sleep
    open = false; # Driver cũ không hỗ trợ module mở
  };
  boot.kernelParams = [ "nvidia-drm.modeset=1" "mem_sleep_default=s2idle" ];

}
