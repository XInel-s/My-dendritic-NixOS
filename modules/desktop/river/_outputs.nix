{ v, ... }: ''
  wlr-randr \
    --output HDMI-A-1 --mode 1920x1080@143.998993Hz --pos 0,0 \
    --output DP-1 --mode 1920x1080@143.981003Hz --pos 1920,0

    riverctl spawn "swaybg -i ${../../../assets/wallpapers/wall.png} -m fill -c ${v.colors.bg}"

  riverctl focus-follows-cursor always #or normal
  riverctl map normal ${v.mod} I focus-output next
  riverctl map normal ${v.mod} U focus-output previous
  riverctl map normal ${v.mod}+Shift I send-to-output next
  riverctl map normal ${v.mod}+Shift U send-to-output previous
''
