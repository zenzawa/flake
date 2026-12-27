{
  pkgs,
  pkgs-unstable,
  ...
}: let
  systemPackages = with pkgs; [
    dconf
    qt6Packages.qt6ct
    qt6.qtwayland
    clang
    networkmanagerapplet
    awww
    pywal
    file
    tree
    git-lfs
    wtype
    kdePackages.dolphin
    kdePackages.plasma-sdk
  ];

  utils = with pkgs; [
    yazi
    btop
    htop
    ripgrep
    bat
    zip
    xz
    unzip
    fastfetch
    gpustat
    gdu
    mpv
    blueman
    brightnessctl
    pavucontrol
    steam-run-free
    ffmpeg
    sourceHighlight
    openssl
    lsof
    wlsunset
    gpu-screen-recorder-gtk
    rsgain # replay gain
  ];

  apps = with pkgs; [
    easyeffects
    kew
    qbittorrent
    proton-vpn
    anki-bin
    songrec
    lazygit
    nicotine-plus
    galaxy-buds-client
    celluloid
    vlc
    firefox
    telegram-desktop
    qalculate-gtk
    discord
    upscayl
    hyprshot
    openutau
    localsend
  ];

  dev = with pkgs; [
    podman-desktop
    nasm
    nodejs
    fnm # node version manager
    direnv
    (python3.withPackages (ps: [ps.evdev]))
    pnpm
    deno
    rustup
    jq # json processor
  ];

  # i3 = with pkgs; [
  #   # Essential i3 packages
  #   i3lock
  #   i3status-rust
  #   rofi
  #   dunst
  #   picom
  #   feh
  #
  #   # System utilities
  #   xss-lock
  #   scrot
  #
  #   # bb
  #   firefox
  # ];

  unstable = with pkgs-unstable; [
    yt-dlp
  ];

in {
  home.packages = systemPackages ++ utils ++ apps ++ dev ++ unstable;
}
