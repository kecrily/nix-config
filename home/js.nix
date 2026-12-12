{ pkgs, config, ... }:

let
  corepackBin =
    name:
    pkgs.writeShellScriptBin name ''
      exec ${pkgs.corepack}/bin/corepack ${name} "$@"
    '';
in
{
  home.packages = with pkgs; [
    nodejs
    deno
    bun

    (lib.hiPrio (corepackBin "npm"))
    (lib.hiPrio (corepackBin "npx"))
    (corepackBin "pnpm")
    (corepackBin "pnpx")
    (corepackBin "yarn")
  ];

  home.sessionVariables = {
    NODE_REPL_HISTORY = "${config.xdg.stateHome}/node/repl_history";
    NPM_CONFIG_USERCONFIG = "${config.xdg.configHome}/npm/npmrc";
    NPM_CONFIG_CACHE = "${config.xdg.cacheHome}/npm";
    PNPM_HOME = "${config.xdg.dataHome}/pnpm";
  };

  home.sessionPath = [
    "${config.xdg.dataHome}/npm/bin"
    "${config.xdg.dataHome}/pnpm/bin"
  ];
}
