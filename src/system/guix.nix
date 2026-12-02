{
  lib,
  osConfig,
  ...
}:
{
  config = lib.mkIf osConfig.services.guix.enable {
    xdg.configFile."guix/channels.scm".source = ./guix/channels.scm;
  };
}
