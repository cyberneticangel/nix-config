{
  programs.tmux = {
    enable = true;
    prefix = "C-a";
    mouse = true;
    keyMode = "vi";
    baseIndex = 1;
    escapeTime = 0;
    historyLimit = 50000;
    terminal = "tmux-256color";

    extraConfig = ''
      set -g renumber-windows on
      set -g status-position bottom
      set -g status-style "bg=default,fg=white"
    '';
  };
}
