{ pkgs, ... }:
{
  imports = [
    ../../killioiden
    ../../modules
    /etc/nixos/hardware-configuration.nix
    ./fonts.nix
    ./locale.nix
    ./noctalia-greeter.nix
    ./services.nix
  ];

  boot = {
    binfmt.emulatedSystems = [ "aarch64-linux" ];
    kernelPackages = pkgs.linuxPackages_latest;
    extraModprobeConfig = ''
      options cfg80211 ieee80211_regdom=DE
    '';
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };

  environment.systemPackages = with pkgs; [
    # System Core
    alacritty
    appimage-run
    bluetui
    curl
    firewalld
    fish
    ffmpeg
    fontconfig
    geoclue2
    gh
    git
    home-manager
    iw
    kitty
    pipewire
    playerctl
    unzip
    upower
    tree
    vim
    wget
    wl-clipboard
    zip

    # User Core
    kdePackages.dolphin
    firefox
    fuzzel
    kdePackages.okular
    libwacom

    # User other
    bitwarden-desktop
    spotify
    proton-vpn

    # Gaming
    dolphin-emu
    r2modman
    prismlauncher
    steam
    steamvr-linux-fixes

    # Communications
    discord
    element-desktop
    signal-desktop
    slack
    vesktop
    whatsapp-electron

    # WM
    hyprland
    hyprshot
    noctalia
    noctalia-greeter
    nwg-displays
    wayland

    # Development
    clang
    deno
    fish-lsp
    lua
    lua-language-server
    nil
    nixd
    neovim
    tree-sitter
    typst
    vscode
    zed-editor-fhs

    # Music
    bandcampsync

    # Misc
    #aseprite
    cmatrix
    fastfetch
    microfetch
  ];

  hardware.bluetooth.enable = true;

  networking.networkmanager.enable = true;

  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    extra-platforms = [ "aarch64-linux" ];
  };
}
