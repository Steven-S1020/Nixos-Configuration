{
  __findFile,
  ...
}:
{
  den.aspects.programs._.graphical = {
    includes = [
      <programs/kitty>
      <programs/virtualbox>
      <programs/wireshark>
      <programs/zen>
    ];
    nixos =
      { pkgs, inputs', ... }:
      {
        environment.systemPackages = with pkgs; [
          # Desktop Apps
          brave
          bitwarden-desktop
          nautilus
          spotify
          vesktop
          zathura

          # Desktop Enviroment Utils
          colloid-icon-theme
          rose-pine-hyprcursor
          nerd-fonts.fira-code

          # Libreoffice
          libreoffice-qt
          hunspell
          hunspellDicts.en_US
        ];

        # Adding MS Fonts for School
        fonts.packages = with pkgs; [
          corefonts
        ];

        # Enable Packages
        hardware.flipperzero.enable = true;
      };
  };
}
