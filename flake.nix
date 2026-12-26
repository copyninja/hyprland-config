{
  description = "Minimalist Hyprland & Waybar configuration for ThinkPad E470";

  outputs = { self }: {
    homeManagerModules.default = import ./home-manager.nix;
  };
}
