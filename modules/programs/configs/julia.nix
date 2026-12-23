{
  den.aspects.programs._.julia = {
    nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        julia-bin
      ];

      environment.sessionVariables = {
        PATH = [ "$HOME/.julia/bin" ];
      };
    };
  };
}
