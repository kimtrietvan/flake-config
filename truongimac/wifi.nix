  { config, lib, pkgs, ... }:
{
  nixpkgs.config.allowInsecurePredicate = pkg: builtins.elem (lib.getName pkg) [ "broadcom-sta" ];
  boot.extraModulePackages = [config.boot.kernelPackages.broadcom_sta];
  boot.kernelModules = ["wl"];
  boot.initrd.kernelModules = [ "wl" ];
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.backend = "iwd";
  security.pam.services.kwallet.enable = false;  
  # config iwd for wifi
  networking.wireless.iwd = {
    enable = true;
    settings.General.EnableNetworkConfiguration = true;
  };
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      Policy.AutoEnable = true;
    
    };
  };
  services.blueman.enable = true;

}
