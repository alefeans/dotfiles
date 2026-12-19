{ pkgs, user, ... }:

let
  version = "0.8.19";
  infinitary = pkgs.runCommand "infinitary-${version}" {
    src = pkgs.fetchurl {
      url = "https://downloads.getinfinitary.com/releases/v${version}/Infinitary-${version}-universal.zip";
      sha256 = "f9407bbef64e584c21a8bd60a1050bd24de286090d811a10a79f211407aa6894";
    };
    nativeBuildInputs = [ pkgs.unzip ];
  } ''
    mkdir -p "$out/Applications"
    unzip -q "$src" 'Infinitary.app/*' -d "$out/Applications"
  '';
in

{
  # Determinate already manages the Nix daemon, so nix-darwin shouldn't.
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin"; # use x86_64-darwin for Intel CPU

  environment.systemPackages = [ infinitary ];

  system.primaryUser = user;
  users.users.${user} = {
    home = "/Users/${user}";
  };
  system.stateVersion = 6;
  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;          # fast key repeat
      InitialKeyRepeat = 15;  # short delay before repeat
      _HIHideMenuBar = true;  # auto-hide the menu bar
      AppleShowAllExtensions = true;
    };
    dock.autohide = true;
    finder.FXPreferredViewStyle = "Nlsv";  # list view by default
    finder.CreateDesktop = false;          # clean desktop
    trackpad.Clicking = true;              # tap to click
  };
  nix-homebrew = {
    enable = true;
    inherit user;
    autoMigrate = true;
  };
  homebrew = {
    enable = true;
    # onActivation.cleanup = "zap";  # remove anything not listed here
    onActivation.autoUpdate = true;
    onActivation.extraFlags = [ "--force" ];
    brews = [
      "actionlint"
      "gitleaks"
      "grype"
      "herdr"
      "k6"
      "rtk"
      "semgrep"
    ];
    casks = [
      "wezterm"
      "claude-code"
    ];
  };
}
