{
  config,
  pkgs,
  lib,
  ...
}:
{

  # --- SSH: key-only, no root, no passwords ---
  services.openssh = {
    enable = true;
    ports = [
      222
    ];
    settings = {
      AllowUsers = [ "vboxuser" ];
      KbdInteractiveAuthentication = false;
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  # --- Firewall (NixOS uses nftables under the hood) ---
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      80
      222
      443
    ];
    allowPing = true;
  };

  # --- Brute-force protection (mainly relevant while public SSH is still on) ---
  services.fail2ban = {
    enable = true;
    maxretry = 3;
    bantime = "1h";
    jails = {
      sshd.settings = {
        port = "222";
        mode = "aggressive";
      };
    };
  };
}
