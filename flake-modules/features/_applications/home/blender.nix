{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.features.blender = {
    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.blender;
      description = "Blender package to use";
    };
  };

  config = {
    home.packages = [ config.features.blender.package ];
  };
}
