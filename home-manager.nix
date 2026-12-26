{ ... }:

let
  scripts = [
    "battery-notify.sh"
    "bluetooth-menu.sh"
    "hypr-telemetry.sh"
    "osd-notify.sh"
    "screenshot.sh"
    "start-hyprland.sh"
  ];

  systemdUnits = [
    "battery-notify.service"
    "battery-notify.timer"
    "hypr-telemetry.service"
    "hypr-telemetry.timer"
  ];
in
{
  xdg.configFile =
    {
      "hypr/hyprland.lua".source = ./hypr-config-draft/hyprland.lua;
      "hypr/hypridle.conf".source = ./hypr-config-draft/hypridle.conf;
      "hypr/hyprlock.conf".source = ./hypr-config-draft/hyprlock.conf;
      "hypr/hyprpaper.conf".source = ./hypr-config-draft/hyprpaper.conf;
      "hypr/wallpaper.png".source = ./hypr-config-draft/wallpaper.png;
      "waybar/config".source = ./hypr-config-draft/waybar/config;
      "waybar/style.css".source = ./hypr-config-draft/waybar/style.css;
    }
    // builtins.listToAttrs (
      map (unit: {
        name = "systemd/user/${unit}";
        value = {
          source = ./hypr-config-draft/systemd/${unit};
        };
      }) systemdUnits
    );

  home.file = builtins.listToAttrs (
    map (script: {
      name = ".local/bin/${script}";
      value = {
        source = ./hypr-config-draft/${script};
        executable = true;
      };
    }) scripts
  );
}
