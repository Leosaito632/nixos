{
  config,
  inputs,
  ...
}:
{
  imports = [
    inputs.noctalia.homeModules.default
    # inputs.caelestia-shell.homeManagerModules.default
  ];
  programs.kitty.extraConfig = ''
    include $HOME/.config/kitty/themes/noctalia.conf
    editor nvim
  '';

  # Noctalia
  programs.noctalia = {
    enable = true;
  };

  # programs.caelestia = {
  #   enable = true;
  #   systemd = {
  #     enable = true; # if you prefer starting from your compositor
  #     target = "graphical-session.target";
  #     environment = [ ];
  #   };
  #   settings = {
  #     bar.statusIcons = [
  #       {
  #         id = "lockStatus";
  #         enabled = true;
  #       }
  #       {
  #         id = "network";
  #         enabled = true;
  #       }
  #       {
  #         id = "bluetooth";
  #         enabled = true;
  #       }
  #       {
  #         id = "battery";
  #         enabled = false;
  #       }
  #     ];
  #     paths.wallpaperDir = "~/Images";
  #   };
  #   cli = {
  #     enable = true; # Also add caelestia-cli to path
  #     settings = {
  #       theme.enableGtk = false;
  #     };
  #   };
  # };
}
