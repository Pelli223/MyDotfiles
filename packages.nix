{ pkgs, lib, ... }:

{
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
    "libfprint-2-tod1-broadcom"
    "discord"
    "discord-unwrapped"
    "steam"
    "steam-unwrapped"
    ];

  environment.systemPackages = with pkgs; [
      wget
      neovim
      kitty
      rofi
      git
      swaylock-effects
      xwayland-satellite
      btop
      swaybg
      zoxide
      fzf
      pywal
      wlogout
      brightnessctl
      playerctl
      keepassxc
      fastfetch
      telegram-desktop
      logiops
      cliphist
      wl-clipboard
      tree-sitter
      gthumb
      nautilus
      libnotify
      pavucontrol
      unzip
      sway-audio-idle-inhibit
      expect
      gpclient
      grim
      slurp
      satty
      jq
      gpu-screen-recorder-gtk
      libheif
      libheif.out
      ];
}
