{pkgs, ...}: {
  programs.dank-material-shell = {
    enable = true;
    systemd = {
      enable = true;
      restartIfChanged = true;
    };

    # niri.includes = {
    #   enableKeybinds = true; # Sets static preset keybinds
    #   enableSpawn = true; # Auto-start DMS with niri and cliphist, if enabled
    # };

    # Core features
    enableSystemMonitoring = true; # System monitoring widgets (dgop)
    # enableClipboard = true; # Clipboard history manager
    enableVPN = true; # VPN management widget
    enableDynamicTheming = true; # Wallpaper-based theming (matugen)
    enableAudioWavelength = true; # Audio visualizer (cava)
    enableCalendarEvents = true; # Calendar integration (khal)

    # plugins
    plugins = {
      BatteryAlert = {
        enable = true;
        src =
          pkgs.fetchFromGitHub {
            owner = "AvengeMedia";
            repo = "dms-plugins";
            rev = "8fa7c5286171c66a209dd74e9a47d6e72ccfdad6";
            hash = "sha256-0RXRgUXXoX+C0q+drsShjx2rCTdmqFzOCR/1rGB/W2E=";
          }
          + "/DankBatteryAlerts";
      };
      K8sManager = {
        enable = true;
        src = pkgs.fetchFromGitHub {
          owner = "psyreactor";
          repo = "dms-kubernetes";
          rev = "6134233f839cce7796b1bd230e15f19b890125da";
          hash = "sha256-o2FDz3q4ACF8ek3s0x2KDbrvGzv8AFEg2O2Q9vDDl8M=";
        };
      };
      # Dankscale — full Tailscale manager (replaces the simple dms-tailscale toggle)
      Dankscale = {
        enable = true;
        src = pkgs.fetchFromGitHub {
          owner = "dwright134";
          repo = "dms-dankscale";
          rev = "fb21277e45a2c77eeb53de48a2008f07ea6892aa";
          hash = "sha256-YyFdgds1XBBVo4RYJTpK6z/U35vyEV01vYFoyTNM98M=";
        };
      };

      wallpaperCarousel = {
        enable = true;
        src = pkgs.fetchFromGitHub {
          owner = "motor-dev";
          repo = "wallpaperCarousel";
          rev = "c08fbb92c39d4d778bb08e520cfd96e395594440";
          hash = "sha256-t70CBhiEBYHa9HvPpCZnfA8eCOWhUlXc6SUa9VprFNE=";
        };
      };
      # Note: won't run on stable dms
      # MediaPlayer = {
      #   enable = true;
      #   src = pkgs.fetchFromGitHub {
      #     owner = "arrifat346afs";
      #     repo = "mediaPlayer";
      #     rev = "71006dc92ae16e3eeb29870cedaa85a2caf08de0";
      #     hash = "sha256-fTKVHvHLqLE69dO3gW38yYJCFKnifSlk9iO/cPgnowA=";
      #   };
      # };
    };

    # anything we want to change from default settings
    settings = {
      # dynamic theming
      currentThemeName = "dynamic";
      matugenScheme = "scheme-tonal-spot";
      runUserMatugenTemplates = true;
      blurWallpaperOnOverview = true;
      syncModeWithPortal = true;
      iconTheme = "System Default";
      borderColor = "surfaceText";
      widgetOutlineColor = "primary";
      gtkThemingEnabled = false;
      qtThemingEnabled = false;
      terminalsAlwaysDark = true;

      # font
      fontFamily = "FiraCode Nerd Font";
      monoFontFamily = "JetBrainsMonoNL Nerd Font Propo";

      # dock config
      showDock = true;
      dockAutoHide = true;
      dockGroupByApp = true;
      dockOpenOnOverview = true;
      dockPosition = 1;
      dockBottomGa = 0;
      dockMargin = 0;
      dockIconSize = 40;
      dockIndicatorStyle = "line";
      dockBorderEnabled = true;
      dockBorderColor = "secondary";
      dockBorderOpacity = 1;
      dockBorderThickness = 1;

      # bar config
      # NOTE: settings.json is home-manager-managed (root-owned store file), so DMS's
      # Settings → Bar editor cannot persist changes — the full bar config is pinned here.
      barConfigs = [
        {
          id = "default";
          name = "Main Bar";
          enabled = true;
          position = 0;
          screenPreferences = [ "all" ];
          showOnLastDisplay = true;
          leftWidgets = [ "launcherButton" "workspaceSwitcher" "focusedWindow" ];
          centerWidgets = [ "music" "clock" "weather" ];
          rightWidgets = [
            "dankscale"
            "systemTray"
            "clipboard"
            "cpuUsage"
            "memUsage"
            "notificationButton"
            "battery"
            "controlCenterButton"
          ];
          spacing = 4;
          innerPadding = 4;
          barLengthPadding = 0;
          bottomGap = 0;
          attachToScreenEdge = false;
          transparency = 1.0;
          widgetTransparency = 1.0;
          squareCorners = false;
          noBackground = false;
          maximizeWidgetIcons = false;
          maximizeWidgetText = false;
          removeWidgetPadding = false;
          widgetPadding = 8;
          batteryColorMode = "theme";
          gothCornersEnabled = false;
          gothCornerRadiusOverride = false;
          gothCornerRadiusValue = 12;
          borderEnabled = false;
          borderColor = "surfaceText";
          borderOpacity = 1.0;
          borderThickness = 1;
          widgetOutlineEnabled = false;
          widgetOutlineColor = "primary";
          widgetOutlineOpacity = 1.0;
          widgetOutlineThickness = 1;
          fontScale = 1.0;
          iconScale = 1.0;
          autoHide = false;
          autoHideStrict = false;
          autoHideDelay = 250;
          showOnWindowsOpen = false;
          openOnOverview = false;
          visible = true;
          popupGapsAuto = true;
          popupGapsManual = 4;
          maximizeDetection = true;
          useOverlayLayer = false;
          scrollEnabled = true;
          scrollXBehavior = "column";
          scrollYBehavior = "workspace";
          shadowIntensity = 0;
          shadowOpacity = 60;
          shadowColorMode = "default";
          shadowCustomColor = "#000000";
          clickThrough = false;
          hoverPopouts = false;
          hoverPopoutDelay = 150;
        }
      ];

      # widget config
      widgetBackgroundColor = "sch";
      widgetColorMode = "colorful";
      use24HourClock = false;
      showSeconds = true;
      useFahrenheit = true;
      privacyShowMicIcon = false;
      privacyShowCameraIcon = false;
      privacyShowScreenShareIcon = false;
    };
  };
}
