{ lib, ... }:
{
  options = {
    username = lib.mkOption {
      type = lib.types.str;
      default = "nel";
    };
    stateVersion = lib.mkOption {
      type = lib.types.str;
      default = "26.05";
    };
    theme = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = {
        bg = "0a0614";
        fg = "c8c0d8";
        dim = "3a2f50";
        bar = "8e82a0";
        accent = "d9d0ea";
        light = "ece6f6";
      };
    };
  };
}
