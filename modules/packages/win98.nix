{ ... }: {
  perSystem = { pkgs, ... }: {

    packages.win98-icons = pkgs.stdenv.mkDerivation {
      pname = "win98-icons";
      version = "1.8.9";

      src = ../../assets/icons-win98.tar.gz;

      nativeBuildInputs = [ pkgs.gtk3 ];

      installPhase = ''
        runHook preInstall

        mkdir -p $out/share/icons/SE98
        cp -rv ./SE98/. $out/share/icons/SE98/

        cd $out/share/icons/SE98

        # 1. REPLICATE THE AWK SCRIPT (Link *_win98.png to *.png) ♡
        find . -name "*_win98.png" | while read -r file; do
          base="''${file%_win98.png}.png"
          if [ ! -e "$base" ]; then
            ln -f "$file" "$base"
          fi
        done

        # 2. NUKE THE BROKEN SYMLINKS THE AUTHOR FORGOT! ♡
        # This finds all symlinks (-xtype l) that point to missing files and deletes them!
        find . -xtype l -delete

        # 3. UPDATE THE CACHE ♡
        gtk-update-icon-cache .

        runHook postInstall
      '';
    };

    packages.win98-gtk = pkgs.stdenv.mkDerivation {
      pname = "win98-gtk";
      version = "1.8.9";

      src = ../../assets/gtk-win98.tar.gz;

      installPhase = ''
        runHook preInstall
        mkdir -p $out/share/themes/win98-qt/
        cp -r ./* $out/share/themes/win98-qt/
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
