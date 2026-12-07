{ config, pkgs, ... }:

let
  
  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

  # Standard .config/directory
  configs = {
   
#    qtile = "qtile";

	i3 = "i3";
    nvim = "nvim";
    rofi = "rofi";
    alacritty = "alacritty";
    picom = "picom";
  
  };

in

{

  home.username = "a9";
  home.homeDirectory = "/home/a9";

  programs.git.enable = true;

  home.stateVersion = "26.11";
  
  programs.zsh = {

    enable = true;
    
    shellAliases = {

#      btw = "echo i use nixos-btw";
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#c-b51nix";
      
    };
    
    shell = pkgs.zsh; # Falls gewünscht (muss ggf. systemweit aktiviert sein)
    
    initExtra = ''



   	'';
  
  };

  xdg.configFile = builtins.mapAttrs

    (name: subpath: {

      source = create_symlink "${dotfiles}/${subpath}";

      recursive = true;

    })

    configs;

  home.packages = with pkgs; [

    neovim
    ripgrep
    nil
    nixpkgs-fmt
    nodejs
    gcc
    rofi
    xwallpaper

  ];

}
