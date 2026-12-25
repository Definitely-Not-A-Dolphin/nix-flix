{
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    inputs.home-manager.nixosModules.default
    ./alacritty.nix
    ./fastfetch.nix
    ./fish.nix
    ./fuzzel.nix
    ./noctalia.nix
  ];

  users.users.killioiden = {
    isNormalUser = true;
    createHome = true;
    home = "/home/killioiden";
    description = "Killioiden";
    extraGroups = [
      "networkmanager"
      "wheel"
      "dialout"
    ];
    shell = pkgs.fish;
  };

  home-manager = {
    backupFileExtension = "bckp";
    extraSpecialArgs = { inherit inputs; };
    useGlobalPkgs = true;
    useUserPackages = true;
    users.killioiden = { config, ... }: {
      home = {
        packages = [ ];
        stateVersion = "26.05"; # no touchy
        file.".config/hypr/.luarc.json".text = builtins.toJSON {
          workspace.library = [
            "${pkgs.hyprland}/share/hypr/stubs"
          ];
          diagnostics.globals = [ "hl" ];
        };
      };
      # xdg.configFile."openxr/1/active_runtime.json".text = builtins.toJSON {
      #   file_format_version = "1.0.0";
      #   runtime = {
      #     VALVE_runtime_is_steamvr = true;
      #     library_path = "${config.users.users.killioiden.home}/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrclient.so";
      #     name = "SteamVR";
      #   };
      # };
      xdg.configFile."openxr/1/active_runtime.json" = {
        source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.local/share/Steam/steamapps/common/SteamVR/steamxr_linux64.json";
        force = true; # overwrite whatever SteamVR or an earlier attempt left there
      };
    };
  };
}
