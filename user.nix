{ config, pkgs, ... }: {

  users.users.a9 = {

    isNormalUser = true;

    description = "a9";

    home = "/home/a9";

    # "wheel" erlaubt sudo, "networkmanager" Netzwerkeinstellungen
    extraGroups = [ 
    
    "wheel" 
    "networkmanager" 
    
    ]; 

    shell = pkgs.zsh; # Falls gewünscht (muss ggf. systemweit aktiviert sein)

    packages = with pkgs; [



    ];

    openssh.authorizedKeys.keys = [

      " a9@c-b51nix"

    ];

  };

}
