{pkgs, ...}: {
  users.users.zenzawa = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "storage"
      "power"
      "video"
      "audio"
      "docker"
      "libvirtd"
      "input"
    ]; 
  };

  users.defaultUserShell = pkgs.zsh;
  programs.zsh.enable = true;
}
