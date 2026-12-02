{
  config,
  pkgs,
  ...
}:
{
  config = {
    home.sessionPath = [ ];
    home.sessionVariables = config.systemd.user.sessionVariables;
  };
}
