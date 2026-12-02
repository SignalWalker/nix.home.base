{
  config,
  pkgs,
  lib,
  ...
}:
{
  config = {
    # fancy ping/traceroute/mtr
    programs.trippy = {
      enable = true;
    };
  };
}
