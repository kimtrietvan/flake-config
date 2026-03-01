# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  virtualisation.docker = {
    enable = true;
    rootless.enable = true;
    rootless.setSocketVariable = true;
    
  };
  # hardware.graphics.enable = true;
  # hardware.graphics.enable32Bit = true;
  # hardware.opengl = {
  #  enable = true;
  #  driSupport32Bit = true;
  # };
  # services.xserver.videoDrivers = ["nouveau"];
  # boot.blacklistedKernelModules = ["nvidia" "nvidia_uvm" "nvidia_modeset" "nvidia_drm"];
  # boot.kernelParams = ["nouveau.noaccel=0"];
  # services.xserver.videoDrivers = [ "nvidia" ];
  # hardware.nvidia = {
  # Quan trọng: iMac 2013 cần bản 470 (Kepler)
  #   package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
  
  #   modesetting.enable = true;
  #   powerManagement.enable = false; # Tắt nếu gặp lỗi khi sleep
  #   open = false; # Driver cũ không hỗ trợ module mở
  # };
  # boot.kernelParams = [ "nvidia-drm.modeset=1" "mem_sleep_default=s2idle" ];


  # networking.hostName = "truonginix"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  # nixpkgs.config.allowInsecurePredicate = pkg: builtins.elem (lib.getName pkg) [ "broadcom-sta" ];
  # boot.extraModulePackages = [config.boot.kernelPackages.broadcom_sta];
  # boot.kernelModules = ["wl"];
  # boot.initrd.kernelModules = [ "wl" ];
  # networking.networkmanager.enable = true;
  # networking.networkmanager.wifi.backend = "iwd";
  # security.pam.services.kwallet.enable = false;  
  # config iwd for wifi
  # networking.wireless.iwd = {
  #   enable = true;
  #   settings.General.EnableNetworkConfiguration = true;
  # };
  # hardware.bluetooth = {
  #   enable = true;
  #   powerOnBoot = true;
  #   settings = {
  #     Policy.AutoEnable = true;
    
  #   };
  # };
  # services.blueman.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Ho_Chi_Minh";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    #keyMap = "us";
    #useXkbConfig = true; # use xkb.options in tty.
  };
  i18n.inputMethod = {
    type = "fcitx5";
    enable = true;
    fcitx5.addons = with pkgs; [
      fcitx5-gtk
      kdePackages.fcitx5-qt
      qt6Packages.fcitx5-unikey
      qt6Packages.fcitx5-configtool 
    ];
    fcitx5.waylandFrontend = true;
  };
  environment.variables = {
    GTK_IM_MODULE = "fcitx";
    QT_IM_MODULE = "fcitx";
    XMODIFIERS = "@im=fcitx";
  };
  # Enable the X11 windowing system.
  # services.xserver.enable = true;
  # Enable KDE plasma desktop 
  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm = {
    enable = true;
  
    wayland.enable = false;
  };
  services.xserver.enable = true;
  programs.kdeconnect.enable = true;
  # touchbar
  # hardware.apple.touchBar = {
  #   enable = true;
  #   package = pkgs.tiny-dfr;
  # };
  zramSwap.enable = true;
  zramSwap.memoryPercent = 100;
  zramSwap.algorithm = "zstd";  
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.nvidia.acceptLicense = true;
  users.users.dinhtruong = {
    isNormalUser = true;
    description = "Dinh Truong";
    extraGroups = [
      "networkmanager"
      "wheel"
      "audio"
      "video"
      "input"
    ];
    packages = with pkgs; [
      pavucontrol
      brave
      telegram-desktop
      vscode
    ];
  };
  # Configure keymap in X11
  services.xserver.xkb.layout = "us";
  
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = false;
  # OR
  # hardware.asahi.enable = true;
  # hardware.asahi.setupAsahiSound = true;
  # security.rtkit.enable = true;
  # services.pipewire = {
  #   enable = true;
  #   pulse.enable = true;
  #   alsa.enable = true;
  #   alsa.support32Bit = true;
  #   jack.enable = true;
  #   wireplumber.enable = true;
  # };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  # users.users.alice = {
  #   isNormalUser = true;
  #   extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
  #   packages = with pkgs; [
  #     tree
  #   ];
  # };

  # programs.firefox.enable = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    git
    mbpfan
    light
    nodejs_24
  ];
  services.mbpfan.enable = true;
  

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.11"; # Did you read the comment?

}

