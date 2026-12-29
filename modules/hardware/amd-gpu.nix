{
  flake.modules.nixos.amd-gpu = { pkgs, ... }: {
    hardware.amdgpu.initrd.enable = true;
    services.xserver.videoDrivers = [ "amdgpu" ];
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };
    environment.systemPackages = with pkgs; [ vulkan-tools mesa-demos radeontop ];
  };
}
