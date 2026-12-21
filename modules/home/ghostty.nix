{
  xdg.configFile."ghostty/config".text = ''
    font-family = JetBrainsMono Nerd Font
    font-size = 12

    theme = Tomorrow Night Bright

    window-padding-x = 10
    window-padding-y = 10

    cursor-style = block
    cursor-style-blink = false

    shell-integration = zsh
    shell-integration-features = no-cursor
    macos-option-as-alt = left

    custom-shader = /Users/dylan/.config/ghostty/shaders/ghostty/cursor_warp.glsl
    custom-shader-animation = always

    scrollback-limit = 10000000
  '';
}
