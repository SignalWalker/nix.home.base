{
  config,
  pkgs,
  lib,
  ...
}:
{
  config = {
    home.packages = [
      pkgs.file # file type info
    ];
  };
}
