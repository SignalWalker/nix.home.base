{
  config,
  pkgs,
  lib,
  ...
}:
let
  prg = config.programs;
  fish = prg.fish;
  zsh = prg.zsh;
  ion = prg.ion;
  nu = prg.nushell;
in
{
  imports = lib.listFilePaths ./shell;

  config = {
    home.packages = [
      pkgs.httm
      pkgs.trashy

      # ls replacement
      pkgs.lr
    ];

    programs.fd = {
      enable = true;
    };

    programs.ripgrep = {
      enable = true;
      arguments = [
        "--type-not=lock"
      ];
    };

    home.shellAliases = {
      ls = "lr -G1";
      ll = "lr -G1 -o t -lXhs";
      lt = "lr -o t -lXhs";
      rt = "trashy put";
    };

    # zoxide is sponsored by ai companies
    programs.z-lua = {
      enable = true;
      enableAliases = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
      enableZshIntegration = true;
    };

    programs.bat = {
      enable = true;
    };

    systemd.user.sessionVariables = {
      MANROFFOPT = "-c"; # fix formatting errors with $MANPAGER
      MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    };

  };
}
