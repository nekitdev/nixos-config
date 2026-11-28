{
  config,
  lib,
  modulesPath,
  ...
}:
let
  notDetected = "/installer/scan/not-detected.nix";
in
{
  imports = [
    (modulesPath + notDetected)
  ];

  boot = {
    initrd = {
      availableKernelModules = [
        "xhci_pci"
        "thunderbolt"
        "vmd"
        "ahci"
        "nvme"
        "usbhid"
      ];
    };

    kernelModules = [ "kvm-intel" ];
  };

  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
