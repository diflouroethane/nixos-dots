{config, pkgs, inputs, lib, ...}: let

user = "dfe";
unstable = inputs.unstable.legacyPackages.x86_64-linux;
in {
    home.username = "${user}";
    home.homeDirectory = "/home/${user}";

    imports = [
        (import ../../modules/defaults/niri/home.nix {inherit pkgs config user;})
    ];

    home.packages = with pkgs; [
        prismlauncher
        localsend
        godot_4_7
        networkmanagerapplet
        aseprite
        
        zola
        # games
        crawl
        crawlTiles
        armagetronad
        veloren
        # heroic

        # misc
        calibre
        strawberry
        blender
        unstable.opencode

        krita
        
    ];
    
    programs.waybar.settings.mainBar."battery".bat = lib.mkForce "BAT1";
     
    programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      obs-pipewire-audio-capture
      ];
    };


    xdg.enable = true;
    xdg.configFile."niri/monitors.kdl".source = config.lib.file.mkOutOfStoreSymlink "/home/dfe/.dotfiles/hosts/tarraco/screens.kdl";
    xdg.configFile."opencode/opencode.jsonc".source = config.lib.file.mkOutOfStoreSymlink "/home/dfe/.dotfiles/modules/opencode.jsonc";
    home.stateVersion = "26.05";
}
