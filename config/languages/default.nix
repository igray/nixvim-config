{
  lib,
  config,
  ...
}:
{
  imports = [
    ./blood.nix
    ./frameworks.nix
    ./treesitter-nvim.nix
    ./nvim-lint.nix
  ];

  options = {
    languages.enable = lib.mkEnableOption "Enable languages module";
  };
  config = lib.mkIf config.languages.enable {
    blood.enable = lib.mkDefault true;
    frameworks.enable = lib.mkDefault true;
    treesitter-nvim.enable = lib.mkDefault true;
    nvim-lint.enable = lib.mkDefault true;
  };
}
