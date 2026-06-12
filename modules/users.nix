{...}:
{
  users.users.vboxuser = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.

    openssh.authorizedKeys.keys = [
      # only works in virtualbox for education purpose
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDJTB/nNNDZ6GuWiwEnidBBl8kVQ67V+1c9P7YG/twZG vboxuser"
    ];
  };
}
