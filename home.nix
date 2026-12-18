{
  inputs,
  config,
  pkgs,
  lib,
  hostName,
  vars,
  ...
}:
let
  luaAssignments = lib.generators.toLua { asBindings = true; } vars;
in
{
  imports = [
    ./modules/home/window_manager
    ./modules/home/theme.nix
    ./modules/home/programs.nix
    ./modules/home/shell.nix
    ./modules/home/desktop-shell.nix
    ./modules/home/opener.nix
  ];

  home.username = "leo";
  home.homeDirectory = "/home/leo";
  home.stateVersion = "25.05";
  home.enableNixpkgsReleaseCheck = false;

  # Secret Service
  services.gnome-keyring.enable = true;
  home.packages = [
    pkgs.gcr_4
    #    inputs.darling-lol.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.metrolist.packages.${pkgs.stdenv.hostPlatform.system}.default
  ]; # Provides org.gnome.keyring.SystemPrompter

  home.sessionVariables = {
    BROWSER = vars.browser;
    DEFAULT_BROWSER = vars.browser;
    TERMINAL = vars.terminal;
    EDITOR = vars.editor;
    VISUAL = vars.editor;
    SHELL = vars.shell;

    HYPRCURSOR_SIZE = toString vars.cursorSize;
    XCURSOR_SIZE = toString vars.cursorSize;

    XDG_SESSION_TYPE = "wayland";
    QT_QPA_PLATFORM = "wayland;xcb";

    QT_QPA_PLATFORMTHEME = "xdgdesktopportal";

    XDG_DATA_DIRS = "$XDG_DATA_DIRS:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}";
  };
  xdg.configFile."hypr/vars.lua".text = luaAssignments;
}
