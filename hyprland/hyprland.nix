{ pkgs, inputs, ... }:

{
  imports = [ inputs.luciole.nixosModules.default ];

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
  # Transition between greeter and WM is not seamless, temp fix to hide tty. remove later if fixed
  environment.sessionVariables.UWSM_SILENT_START = "2";

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  programs.luciole.enable = true;
  services.gvfs.enable = true;

  fonts.packages = with pkgs; [
    (google-fonts.override { fonts = [ "Google Sans Flex" "Newsreader" ]; })
    nerd-fonts.hack
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
  ];

  fonts.fontconfig.defaultFonts = {
    monospace = [ "Hack Nerd Font Mono" "Noto Sans Mono" "Noto Sans Mono CJK JP" "Noto Color Emoji" ];
    sansSerif = [ "Google Sans Flex" "Noto Sans" "Noto Sans CJK JP" "Noto Color Emoji" ];
    serif     = [ "Newsreader" "Noto Serif" "Noto Serif CJK JP" "Noto Color Emoji" ];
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
    btop
    bibata-cursors
    adw-gtk3
    seahorse
    wl-clipboard
  ];

}
