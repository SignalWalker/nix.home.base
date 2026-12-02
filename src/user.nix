{
  lib,
  ...
}:
{
  imports = lib.listFilePaths ./user;
}
