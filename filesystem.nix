{

  imports = [
    ./snapraid.nix
  ];

  programs.fuse.userAllowOther = true;

  environment.systemPackages = with pkgs; [
    gptfdisk
    xfsprogs
    parted
    snapraid
    mergerfs
    mergerfs-tools
  ];

  # This fixes the weird mergerfs permissions issue
  boot.initrd.systemd.enable = true;

  fileSystems.${hl.mounts.fast} = {
    device = "cache";
    fsType = "zfs";
  };

  fileSystems."/mnt/ssd1" = {
    device = "/dev/disk/by-uuid/15D2020D-8E55-45A0-A0D5-AF240A3926D0";
    fsType = "xfs";
  };

  fileSystems."/mnt/ssd2" = {
    device = "/dev/disk/by-uuid/15D2020D-8E55-45A0-A0D5-AF240A3926D0";
    fsType = "xfs";
  };

  fileSystems."/mnt/ssd3" = {
    device = "/dev/disk/by-uuid/A3326090-7663-492D-9A26-15EB02A10897";
    fsType = "xfs";
  };

  fileSystems."/mnt/ssdparity1" = {
    device = "/dev/disk/by-uuid/FE0BC2F0-D87E-4D66-9070-0CA45F3EBE37";
    fsType = "xfs";
  };
  
};
