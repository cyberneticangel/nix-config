{ pkgs, ... }:

{
  programs.helix = {
    enable = true;

    settings = {
      theme = "base16_default";

      editor = {
        line-number = "relative";
        cursorline = true;
        true-color = true;
        auto-format = true;

        indent-guides.render = true;

        cursor-shape = {
          insert = "bar";
          normal = "block";
          select = "underline";
        };
      };
    };

    languages = {
      language = [
        {
          name = "nix";
          auto-format = true;

          formatter = {
            command = "${pkgs.nixfmt}/bin/nixfmt";
          };
        }
      ];
    };
  };
}
