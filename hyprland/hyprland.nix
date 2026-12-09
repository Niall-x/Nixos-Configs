{ pkgs, inputs, ... }:

{
  boot = {
    plymouth = {
      enable = true;
      theme = "breeze";
      logo = "${pkgs.nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake-white.png";
    };
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];
    loader.timeout = 0;
  };

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "niall" ];
    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
      auth.allow_empty_password = true;
      appearance.hide_logo = true;
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };
  };
  # Current limitation with greeter causes tty to flash on login and shutdown. temp fix remove if possible
  environment.sessionVariables.UWSM_SILENT_START = "2";

  # For trash and remote folder support in file browser
  services.gvfs.enable = true;

  fonts.packages = with pkgs; [
    google-fonts
    nerd-fonts.hack
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
  ];

  fonts.fontconfig.defaultFonts = {
    monospace = [ "Hack Nerd Font Mono" "Noto Sans Mono" "Noto Color Emoji" ];
    sansSerif = [ "Google Sans Flex" "Noto Sans" "Noto Color Emoji" ];
    serif     = [ "Newsreader" "Noto Serif" "Noto Color Emoji" ];
    emoji     = [ "Noto Color Emoji" ];
  };

  # Enable configuration of gnome and gtk settings (theme declared in home.nix)
  programs.dconf.enable = true;

  # Services to keep nextcloud client loggedin for nautilus
  services.gnome.gnome-keyring.enable = true;

  services.flatpak.enable = true;
  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.flatpak ];
    script = ''
      flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    '';
  };

  environment.systemPackages = with pkgs; [
    # Desktop Hyprland
    kitty
    neovim
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    libheif
    libheif.out
    btop
    xdg-user-dirs
    bibata-cursors
    adw-gtk3
    seahorse
  ];

}
