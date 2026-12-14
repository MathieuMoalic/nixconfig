{
  flake.homeModules.desktop = {
    pkgs,
    self,
    ...
  }: {
    imports = with self.homeModules; [
      hyprland
      theme
      zathura
      wlr-which-key
      mangohud
      coding-agents
    ];

    services.mpris-proxy.enable = true; # pause/play bluetooth commands
    home.packages = with pkgs; [
      rofi-bluetooth
      pulseaudio
      brillo
      libnotify
      wl-clipboard
      ripdrag
      # vscode
      deezer-enhanced
      libreoffice
      mpv
      vlc
      gimp
      inkscape
      nomacs
      zathura
      chromium
      slurp
      grim
      gamescope
      unstable.protonup-qt
      heroic
      unstable.umu-launcher
    ];
    programs = {
      fish.shellAliases = {
        rd = "ripdrag -x";
      };
      librewolf = {
        enable = true;
        settings = {
          "webgl.disabled" = false;
          "privacy.resistFingerprinting" = false;
          "privacy.clearOnShutdown.history" = false;
          "privacy.clearOnShutdown.downloads" = false;
          "identity.fxaccounts.enabled" = true;
        };
      };
    };
    xdg.mimeApps = {
      enable = true;
      # This changes $XDG_CONFIG_HOME/mimeapps.list
      defaultApplications = {
        "text/html" = "librewolf.desktop";
        "x-scheme-handler/http" = "librewolf.desktop";
        "x-scheme-handler/https" = "librewolf.desktop";
        "application/pdf" = "librewolf.desktop";
        "inode/directory" = "thunar.desktop";
        "application/x-directory" = "thunar.desktop";
        "image/avif" = "org.nomacs.ImageLounge.desktop";
        "image/bmp" = "org.nomacs.ImageLounge.desktop";
        "image/gif" = "org.nomacs.ImageLounge.desktop";
        "image/heic" = "org.nomacs.ImageLounge.desktop";
        "image/heif" = "org.nomacs.ImageLounge.desktop";
        "image/jpeg" = "org.nomacs.ImageLounge.desktop";
        "image/jxl" = "org.nomacs.ImageLounge.desktop";
        "image/png" = "org.nomacs.ImageLounge.desktop";
        "image/tiff" = "org.nomacs.ImageLounge.desktop";
        "image/webp" = "org.nomacs.ImageLounge.desktop";
        "image/x-eps" = "org.nomacs.ImageLounge.desktop";
        "image/x-ico" = "org.nomacs.ImageLounge.desktop";
        "image/x-portable-bitmap" = "org.nomacs.ImageLounge.desktop";
        "image/x-portable-graymap" = "org.nomacs.ImageLounge.desktop";
        "image/x-portable-pixmap" = "org.nomacs.ImageLounge.desktop";
        "image/x-xbitmap" = "org.nomacs.ImageLounge.desktop";
        "image/x-xpixmap" = "org.nomacs.ImageLounge.desktop";
      };
    };
  };
}
