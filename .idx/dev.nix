# IDX Environment Configuration for Exato Watch Face
{ pkgs, ... }: {
  channel = "stable-23.11";

  packages = [
    pkgs.jdk17
    pkgs.gradle
  ];

  env = {
    JAVA_HOME = "${pkgs.jdk17}";
  };

  idx = {
    extensions = [
      "vscjava.vscode-java-pack"
      "vscjava.vscode-gradle"
      "redhat.java"
    ];

    workspace = {
      onCreate = {
        install-android-sdk = ''
          # Android SDK será configurado automaticamente pelo IDX
          echo "Configurando ambiente Android..."
        '';
      };
    };

    previews = {
      enable = false;
    };
  };
}
