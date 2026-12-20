Output assets/demo.gif

Require jalebi

Set Shell "zsh"
Set FontSize 18
Set Width 1200
Set Height 800
Set Padding 20
Set LineHeight 1.1
Set TypingSpeed 40ms
Set FontFamily "Maple Mono"
Set Theme "Kanagawa"
Set WindowBar "Colorful"
Set PlaybackSpeed 1
Set Margin 20
Set MarginFill "#674EFF"
Set BorderRadius 10

# Project overview
Type "jalebi --limit 3 ../api-gateway"
Sleep 1s
Enter
Sleep 3s

# Focused developer-note discovery
Ctrl+L
Type "jalebi --type tags --tag 'TODO|FIXME' --limit 5 ../api-gateway"
Sleep 0.5s
Enter
Sleep 3s

# Combined filters
Ctrl+L
Type "jalebi --type tags --tag 'TODO|FIXME' --lang 'javascript|typescript' --limit 5 ../api-gateway"
Sleep 0.5s
Enter
Sleep 3s
