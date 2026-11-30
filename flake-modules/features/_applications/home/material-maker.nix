{
  pkgs,
  ...
}:

{
  config = {
    home.packages = [ pkgs.material-maker ];
  };
}
