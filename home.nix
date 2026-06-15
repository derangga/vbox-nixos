{ config, pkgs, ... }:

{
  home.username = "vboxuser";
  home.homeDirectory = "/home/vboxuser";

  home.packages = with pkgs; [
    ripgrep
    fd
    jq
  ];

  programs = {
    bash = {
      enable = true;
      bashrcExtra = ''
        eval "$(fnm env --use-on-cd --shell bash)"
      '';
      shellAliases = {
        ll = "ls -la";
        rebuild = "sudo nixos-rebuild switch --flake ~/nix#nixos-server";
      };
    };

    fzf = {
      enable = true;
      enableBashIntegration = true;
    };

    lazygit = {
      enable = true;
      enableBashIntegration = true;
    };
  };

  home.stateVersion = "25.11";
}
