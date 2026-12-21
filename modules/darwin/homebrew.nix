{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "none";
    };

    casks = [
      "ghostty"
      "font-jetbrains-mono-nerd-font"
      "karabiner-elements"
    ];
  };
}
