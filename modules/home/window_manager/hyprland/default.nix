{ pkgs, vars, ... }:
{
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
        content = ./monitors.lua;
        autoLoad = true;
      };

      "window-rules" = {
        content = ./window-rules.lua;
        autoLoad = true;
      };

      "workspace-rules" = {
        content = ./workspace-rules.lua;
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
