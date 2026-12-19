{ hostname, config, lib, ... }:

{
  # Kitty terminal settings including importing noctalia colours
  programs.kitty = {
    enable = true;
    extraConfig = ''
      include themes/noctalia.conf
    '';
    settings = {
      background_opacity = "0.55";
      shell_integration = "no-cursor";
      cursor_shape = "block";
      cursor_shape_unfocused = "hollow";
      cursor_trail = "1";
      cursor_trail_decay = "0.1 0.4";
      cursor_trail_start_threshold = "0";
      scrollbar = "scrolled";
      scrollbar_jump_on_click = "no";
      enable_audio_bell = "no";
      confirm_os_window_close = "0";
      font_family = "Hack Nerd Font Mono";
    };
  };

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    # Used Directories
    documents = "${config.home.homeDirectory}/Documents";
    download  = "${config.home.homeDirectory}/Downloads";
    pictures  = "${config.home.homeDirectory}/Pictures";
    projects  = "${config.home.homeDirectory}/Projects";
    extraConfig.SCREENSHOTS = "${config.home.homeDirectory}/Pictures/Screenshots";
    # Unused Directories
    desktop     = null;
    music       = null;
    videos      = null;
    publicShare = null;
    templates   = null;
  };

  # Gnome settings for specifying GTK theme (requires programs.dconf.enable = true)
  dconf.settings."org/gnome/desktop/interface" = {
    gtk-theme = "adw-gtk3-dark";
    color-scheme = "prefer-dark"; # or prefer-light
  };

  # Live-editable main config (symlink straight to /etc/nixos)
  xdg.configFile."hypr/hyprland.lua".source =
    config.lib.file.mkOutOfStoreSymlink "/etc/nixos/hyprland/hyprland.lua";
  # Per-host monitors, only linked if the host has one
  xdg.configFile."hypr/monitors.lua" = lib.mkIf (builtins.pathExists ../hosts/${hostname}/monitor-configs/hyprland-monitors.lua) {
    source = config.lib.file.mkOutOfStoreSymlink "/etc/nixos/hosts/${hostname}/monitor-configs/hyprland-monitors.lua";
  };

  # Small script for running hyprctl reload when noctalia has changed wallpaper for instant hyrpland color changing
  xdg.configFile."noctalia/hooks.toml".text = ''
    [hooks]
    colors_changed = "hyprctl reload"
  '';

}
