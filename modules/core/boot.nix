{
  pkgs,
  currentPi,
  ...
}:
{
  boot =
    if currentPi then
      {
        loader = {
          grub.enable = false;
          generic-extlinux-compatible.enable = true;
        };
      }
    else
      {
        binfmt.emulatedSystems = [ "aarch64-linux" ];

        kernelPackages = pkgs.linuxPackages_latest;

        loader = {
          systemd-boot.enable = true;
          efi.canTouchEfiVariables = true;
        };
      };
}
