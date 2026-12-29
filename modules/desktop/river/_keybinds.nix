{ v, ... }: ''
  # apps
  riverctl map normal ${v.mod} Q spawn ${v.term}
  riverctl map normal ${v.mod} D spawn bemenu-run
  riverctl map normal ${v.mod} E spawn thunar
  riverctl map normal ${v.mod} W spawn firefox
  riverctl map normal ${v.mod}+Control L spawn "swaylock -f -c 000000"

  # windows
  riverctl map normal ${v.mod}+Shift Q close
  riverctl map normal ${v.mod}+Shift E exit
  riverctl map normal ${v.mod} J focus-view next
  riverctl map normal ${v.mod} K focus-view previous
  riverctl map normal ${v.mod}+Shift J swap next
  riverctl map normal ${v.mod}+Shift K swap previous
  riverctl map normal ${v.mod} Return zoom
  riverctl map normal ${v.mod} F toggle-fullscreen
  riverctl map normal ${v.mod} Space toggle-float

  #alt tab
  riverctl map normal Alt Tab focus-previous-tags

  # mouse
  riverctl map-pointer normal ${v.mod} BTN_LEFT move-view
  riverctl map-pointer normal ${v.mod} BTN_RIGHT resize-view

  for i in $(seq 1 9); do
    tags=$((1 << (i - 1)))
    riverctl map normal ${v.mod} $i set-focused-tags $tags
    riverctl map normal ${v.mod}+Shift $i set-view-tags $tags
  done

  riverctl map normal ${v.mod}+Shift S spawn 'grim -g "$(slurp)" - | wl-copy'
  riverctl map -repeat normal None XF86AudioRaiseVolume spawn 'wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+'
  riverctl map -repeat normal None XF86AudioLowerVolume spawn 'wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-'
  riverctl map normal None XF86AudioMute spawn 'wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle'
''
