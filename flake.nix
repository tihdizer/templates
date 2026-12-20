{
  description = "Personal project templates";

  inputs = { };

  outputs =
    _:
    let
      entries = builtins.readDir ./.;

      isTemplateDir = name: type: type == "directory" && builtins.substring 0 1 name != ".";

      templateNames = builtins.filter (name: isTemplateDir name entries.${name}) (
        builtins.attrNames entries
      );

      mkTemplate =
        name:
        let
          path = ./. + "/${name}";
          flakeFile = path + "/flake.nix";
          description =
            if builtins.pathExists flakeFile then
              (import flakeFile).description or "${name} template"
            else
              "${name} template";
        in
        {
          inherit path description;
        };
    in
    {
      templates = builtins.listToAttrs (
        map (name: {
          inherit name;
          value = mkTemplate name;
        }) templateNames
      );
    };
}
