{ v, ... }: ''
  dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=river

  riverctl keyboard-layout -model abnt2 -options ${v.kbToggle} ${v.kbLayouts}
  riverctl set-repeat 50 300

  riverctl xcursor-theme ${v.cursor} ${toString v.cursorSize}
  riverctl background-color 0x181818
  riverctl border-color-focused 0x93a1a1
  riverctl border-color-unfocused 0x586e75
  riverctl border-width 2
''
