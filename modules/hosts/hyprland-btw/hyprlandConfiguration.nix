{
  inputs,
  lib,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.hyprlandConfiguration = moduleWithSystem (
    {
      pkgs,
      inputs',
      self',
      system,
      ...
    }:
    {
      networking = {
        hostName = "hyprland-btw";
        networkmanager.enable = true;
      };

      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };

      services.ratbagd.enable = true;

      programs.xwayland.enable = true;

      environment.systemPackages =
        with pkgs;
        [
          inputs'.zen-browser.packages.default
          inputs'.hyprland.packages.default
          piper
          proton-vpn-cli
          prismlauncher
          vicinae
          wl-clipboard
          grim
          slurp
          heroic
          kdePackages.qt6ct
        ]
        ++ (with self'.packages; [
          nh
          xcursor-pixel
          spicetify
          hyprland
          nvim
          nvim-config
          kitty
          win98-qt
          win98-gtk
          win98-icons
        ]);

      fonts.packages = with pkgs; [
        noto-fonts
        noto-fonts-color-emoji
        noto-fonts-cjk-serif
        fira-code
        self'.packages.script12
        self'.packages.fairfax
        self'.packages.w95fa

      ];

      xdg.portal = {
        enable = true;

        configPackages = [
          inputs'.hyprland.packages.default
          pkgs.xdg-desktop-portal-hyprland
          pkgs.xdg-desktop-portal-gtk
        ];

        extraPortals = [
          pkgs.xdg-desktop-portal-hyprland
          pkgs.xdg-desktop-portal-gtk
        ];

        config.common.default = "*";
      };

      hjem.users.lili = {
        enable = true;
        environment.sessionVariables = {
          GTK_THEME = "win98-gtk";
          GTK_ICON_THEME = "win98-icons";
          QT_QPA_PLATFORMTHEME = "qt6ct";
        };

        xdg.config.files."hypr".source = ../../../assets/hypr;
        xdg.config.files."fontconfig/config.d".text = ''
          <?xml version="1.0"?>
          <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
          <fontconfig>
            <match t
            arget="font">
              <test name="family"><string>Fairfax</string></test>
              <edit name="spacing" mode="assign"><int>100</int></edit>
              <edit name="globaladvance" mode="assign"><bool>false</bool></edit>
            </match>
          </fontconfig>
        '';
      };

      programs.nixcord = {
        enable = true;
        discord.phoenix.enable = true;
        user = "lili";
        discord.electron.enable = true;

        config.plugins =
          let
            basicPlugins = [
              "messageLogger"
              "webRichPresence"
              "betterFolders"
              "betterGifPicker"
              "betterRoleDot"
              "crashHandler"
              "customRpc"
              "dontRoundMyTimestamps"
              "fakeNitro"
              "fixImagesQuality"
              "gifPaste"
              "petpet"
              "betterActivities"
              "gifMaker"
              "noNitroUpsell"
              "cancelFriendRequest"
              "richPresence"
              "rpcEditor"
              "splitLargeMessages"
            ];

            enabledPlugins = lib.genAttrs basicPlugins (name: {
              enable = true;
            });

            customPlugins = {
              musicRichPresence = {
                enable = true;
                scrobblerBackend = "lastfm";
                shareUsername = false;
                clickableLinks = true;
                hideWithSpotify = true;
                hideWithActivity = false;
                statusName = "{album} | {title}";
                statusDisplayType = "artist";
                nameFormat = "artist-first";
                useListeningStatus = false;
                missingArt = "logo";
                showAlbumCover = true;
                username = "Matercan";
                showLogo = true;
              };
            };
          in
          enabledPlugins // customPlugins;
      };

      services.gnome.gnome-keyring.enable = true;

      programs.steam = {
        enable = true;
        gamescopeSession.enable = true;
      };

      i18n.inputMethod = {
        enable = true;
        type = "fcitx5";
        fcitx5.addons = with pkgs; [
          fcitx5-gtk
          fcitx5-mozc
          kdePackages.fcitx5-chinese-addons
        ];
      };

      programs.nix-ld.enable = true;
      programs.nix-ld.libraries = with pkgs; [
        fuse
        icu
      ];

      programs.appimage.enable = true;
      programs.appimage.binfmt = true;

      imports = [
        ./_hardware-configuration.nix
        inputs.nixcord.nixosModules.nixcord
      ];
    }
  );
}
