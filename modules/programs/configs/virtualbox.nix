{
  den.aspects.programs._.virtualbox =
    { user, ... }:
    {
        nixos = {
            virtualisation.virtualbox.host = {
                enable = true;
            };

            users.extraGroups.vboxusers.members = [ "${user.userName}" ];
        };
    };

}
