{ inputs, ... }:
{
  den.aspects.programs._.zen.homeManager =
    { ... }:
    {
      imports = [ inputs.zen-browser.homeModules.beta ];

      programs.zen-browser = {
        enable = true;
        setAsDefaultBrowser = true;
      };
    };
}
