{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    neovim
    tree-sitter
    lua5_1
    luarocks
  ];

  # disable mason.nvim and resolve tools from $PATH
  environment.sessionVariables.NVIM_MASON_DISABLED = "1";
}
