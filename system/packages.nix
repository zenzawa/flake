{
  inputs,
  pkgs,
  ...
}: let
  system = with pkgs; [
    zsh
    kitty
    timeshift
    pulseaudio
    ntfs3g
    libnotify
    go-mtpfs
    quickshell
    qt5.qtquickcontrols2
    qt5.qtgraphicaleffects
    qt5.qtsvg
    qt5.qtimageformats
    qt5.qtmultimedia
    qt6.qtsvg
    qt6.qtimageformats
    qt6.qtmultimedia
    kdePackages.qt5compat
    kdePackages.kpipewire
    kdePackages.baloo
    cpuid
    playerctl
    xinit
    hypridle
    swayosd
    iw
    nvme-cli
  ];

  vulkan = with pkgs; [
    vulkan-tools
    vulkan-headers
    vulkan-loader
    vulkan-validation-layers
  ];

  dev = with pkgs; [
    git
    wget
    gcc
    gnumake
    gdb
    docker-compose
    cmake
    # (llama-cpp.override {cudaSupport = true;})
  ];

  apps = with pkgs; [
    (waybar.overrideAttrs (oldAttrs: {
      mesonFlags = oldAttrs.mesonFlags ++ ["-Dexperimental=true"];
    }))
    nautilus
    xclip
    wl-clipboard
    cliphist
    ungoogled-chromium
    inputs.needy-widgets.packages.${pkgs.system}.default
  ];

  virt = with pkgs; [
    distrobox
    qemu
    virt-manager
    virt-viewer
    virtiofsd
    spice
    spice-gtk
    spice-protocol
  ];

  evadm = pkgs.stdenv.mkDerivation {
    name = "evadm";
    src = ../dots/evadm;
    installPhase = ''
      mkdir -p $out/share/sddm/themes/evadm
      cp -r * $out/share/sddm/themes/evadm
    '';
  };
in {
  environment.systemPackages =
    system
    ++ vulkan
    ++ dev
    ++ apps
    ++ virt
    ++ [evadm];
}
