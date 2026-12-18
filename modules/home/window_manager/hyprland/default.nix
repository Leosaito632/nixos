{
  pkgs,
  vars,
  hostName,
  lib,
  ...
}:
let
  workspaceRulesFile =
    if hostName == "desktop" then ./workspace-rules-desktop.lua else ./workspace-rules-laptop.lua;
  monitorFile = if hostName == "desktop" then ./monitors-desktop.lua else ./monitors-laptop.lua;
  luaAssignments = lib.generators.toLua { asBindings = true; } vars;
in
{
  xdg.configFile."hypr/vars.lua".text = luaAssignments;
  xdg.dataFile."hypr/stubs".source = "${pkgs.hyprland}/share/hypr/stubs"; # Lua Stubs

  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;
    configType = "lua";
    extraLuaFiles = {

      "binds" = {
        content = ./binds.lua;
        autoLoad = true;
      };

      "monitors" = {
        content = monitorFile;
        autoLoad = true;
      };

      "window-rules" = {
        content = ./window-rules.lua;
        autoLoad = true;
      };

      "workspace-rules" = {
        content = workspaceRulesFile;
        autoLoad = true;
      };

      "autostart" = {
        content = ./autostart.lua;
        autoLoad = true;
      };

      "look-and-feel" = {
        content = ./look-and-feel.lua;
        autoLoad = true;
      };

      "input" = {
        content = ./input.lua;
        autoLoad = true;
      };
    };
    extraConfig = ''
      require("noctalia").apply_theme()
    '';
  };
}
