{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    godot
    godot-export-templates-bin
  ];

  home.file.".local/share/godot/export_templates".source =
    "${pkgs.godot_4-export-templates-bin}/share/godot/export_templates";

  home.sessionVariables = {
    GODOT_JAVA_SDK_PATH = "${pkgs.jdk17}";
    GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=/etc/android-sdk/build-tools/35.0.0/aapt2";
  };

  programs.zed-editor = {
    enable = true;
    extensions = [ "gdscript" ];
    userSettings = {
      lsp.gdscript = {
        initialization_options = {
          editor_host = "127.0.0.1";
          editor_port = 6005;
        };
      };
      # Let clangd find libstdc++ headers on NixOS (needed by GDExtensions).
      lsp.clangd = {
        binary.arguments = [
          "--query-driver=/run/current-system/sw/bin/g++,/nix/store/*gcc*/bin/g++"
        ];
      };
    };
  };
}
