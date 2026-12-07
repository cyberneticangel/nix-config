{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      add_newline = false;

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
      };

      directory = {
        truncation_length = 3;
        truncate_to_repo = false;
        style = "bold cyan";
      };

      git_branch.style = "bold purple";
      git_status.style = "bold yellow";

      hostname = {
        ssh_only = true;
      };

      username.show_always = false;
    };
  };
}
