{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
let
  esp = config.boot.loader.efi.efiSysMountPoint;
in
{
  imports = [
    ./development.nix
    ./greeter.nix
  ];
  ####
  # BOOT
  ####

  boot.loader.systemd-boot.enable = false;

  boot.loader.efi = {
    canTouchEfiVariables = true;
    efiSysMountPoint = "/boot";
  };

  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_full;
      swtpm.enable = true;
    };
  };

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
    useOSProber = true;
    configurationLimit = 10;
    memtest86.enable = true;
    extraEntries = ''
      menuentry "BIOS" {
        fwsetup
      }
    '';
    # Copia grubx64.efi para BOOTx64.EFI (fallback)
    extraInstallCommands = ''
      ${pkgs.coreutils}/bin/install -D -m 0644 \
        ${esp}/EFI/NixOS-boot/grubx64.efi \
        ${esp}/EFI/BOOT/BOOTX64.EFI
    '';
  };

  boot.tmp.cleanOnBoot = true;

  ####
  # NIX
  ####

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;

  ####
  # SISTEMA
  ####

  hardware.graphics.enable = true;

  networking.networkmanager.enable = true;
  time.timeZone = "America/Sao_Paulo";
  i18n = {
    defaultLocale = "en_US.UTF-8";
    supportedLocales = [
      "en_US.UTF-8/UTF-8"
      "pt_BR.UTF-8/UTF-8"
    ];
    extraLocaleSettings = {
      LC_ADDRESS = "pt_BR.UTF-8";
      LC_IDENTIFICATION = "pt_BR.UTF-8";
      LC_MEASUREMENT = "pt_BR.UTF-8";
      LC_MONETARY = "pt_BR.UTF-8";
      LC_NAME = "pt_BR.UTF-8";
      LC_NUMERIC = "pt_BR.UTF-8";
      LC_PAPER = "pt_BR.UTF-8";
      LC_TELEPHONE = "pt_BR.UTF-8";
      LC_TIME = "pt_BR.UTF-8";
    };
  };

  programs.dconf.enable = true;
  ####
  # AUDIO
  ####

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  ####
  # UTILITÁRIOS
  ####

  services.udisks2.enable = true;
  services.gvfs.enable = true;
  services.upower.enable = true;

  ####
  # GUI
  ####

  #   programs.mango = {
  #     enable = true;
  #   };

  programs.hyprland.enable = true;

  services.xserver.enable = true;

  ####
  # USUÁRIO
  ####

  programs.fish = {
    enable = true;
  };

  users.users.leo = {
    isNormalUser = true;
    description = "Leonardo Saito";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "input"
      "minecraft"
    ];
    shell = pkgs.fish;
  };

  ####
  # BLUETOOTH
  ####

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Funcionar controle por bluetooth na steam
  hardware.steam-hardware.enable = true;
  # Funcionar controle do siwtch
  services.joycond.enable = true;

  services.blueman.enable = true;

  ###
  # POLKIT pra poder usar GPARTED
  ###
  security.polkit.enable = true;

  ####
  # SWAP
  ####

  #swapDevices = [
  #  {
  #    device = "/swapfile";
  #    size = 8192;
  #  }
  #];

  ####
  # udev rules for keychron keyboard
  ####

  services.udev.packages = [
    pkgs.via
  ];

  ####
  # Tailscale
  ####
  services.tailscale = {
    enable = true;
  };

  ###
  # SSH
  ###
  services.openssh.enable = true;

  services.gnome.gnome-keyring.enable = true;
  security.pam.services = {
    gdm.enableGnomeKeyring = true;
    greetd.enableGnomeKeyring = true;
  };

  ###
  # STATE VERSION
  ###
  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
    cores = 10;
    max-jobs = 2;
  };
  system.stateVersion = "25.05";

}
