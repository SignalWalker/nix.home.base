{
  config,
  pkgs,
  lib,
  ...
}:
{
  config = {
    programs.nushell = {
      enable = true;
    };
  };
}
