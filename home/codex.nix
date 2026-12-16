{...}: {
  programs.codexDesktopLinux = {
    enable = true;

    linuxFeatures = ["read-aloud" "ui-tweaks"];
  };
}
