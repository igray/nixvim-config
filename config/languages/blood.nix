{
  pkgs,
  lib,
  config,
  ...
}:
let
  # The queries in this repository are for Zed; blood-nvim provides the Neovim ones.
  blood-grammar = pkgs.tree-sitter.buildGrammar {
    language = "blood";
    version = "0.1.0";
    src = pkgs.fetchFromGitHub {
      owner = "anomalyco";
      repo = "tree-sitter-blood";
      rev = "53868306130cb4039580b2d12bf9d57684f93ab8";
      hash = "sha256-5QUow1++wPsIuoDDuCIO/WQfLENPzgGqlgAFRE8BxIc=";
    };
    postInstall = "rm -r $out/queries";
  };

  blood-nvim = pkgs.vimUtils.buildVimPlugin {
    pname = "blood.nvim";
    version = "0-unstable-2026-12-26";
    src = pkgs.fetchFromGitHub {
      owner = "anomalyco";
      repo = "blood";
      rev = "3933fa0983e784924c031f257abf0c252341f927";
      sparseCheckout = [ "editors/nvim" ];
      hash = "sha256-DWosOOnVzS85p6Z8ungr8vQZQzqlHY7UVrpHm3HT8Jo=";
    };
    sourceRoot = "source/editors/nvim";
  };
in
{
  options = {
    blood.enable = lib.mkEnableOption "Enable blood module";
  };
  config = lib.mkIf config.blood.enable {
    extraPlugins = [ blood-nvim ];

    plugins.treesitter.grammarPackages = [ blood-grammar ];

    lsp.servers.blood = {
      enable = true;
      # `blood` comes from the PATH of the project Neovim runs in.
      package = null;
      config = {
        cmd = [
          "blood"
          "lsp"
        ];
        filetypes = [ "blood" ];
        root_markers = [
          "workspace.blood"
          "package.blood"
          ".git"
        ];
        workspace_required = true;
      };
    };
  };
}
