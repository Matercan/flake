{ ... }: {
  perSystem = { pkgs, ... }: {
    
    packages.win98-icons = pkgs.stdenv.mkDerivation {
      pname = "win98-icons";
      version = "1.8.9";

      src = ../../assets/icons-win98.tar.gz;

      installPhase = ''
        runHook preInstall
        mkdir -p $out/share/icons
        # Copy the contents into the icons folder! ♡
        cp -r ./* $out/share/icons/
        runHook postInstall
      '';
    };

    packages.win98-gtk = pkgs.stdenv.mkDerivation {
      pname = "win98-gtk";
      version = "1.8.9"; 

      src = ../../assets/gtk-win98.tar.gz;

      installPhase = ''
        runHook preInstall
        mkdir -p $out/share/themes
        cp -r ./* $out/share/themes/
        runHook postInstall
      '';
    };

    packages.win98-qt = pkgs.stdenv.mkDerivation {
      pname = "win98-qt";
      version = "1.0.0"; 

      src = ../../assets/qt-win98.tar.gz;

      installPhase = ''
        runHook preInstall
        mkdir -p $out/share/themes
        cp -r ./* $out/share/themes/
        runHook postInstall
      '';
    };

  };
}
