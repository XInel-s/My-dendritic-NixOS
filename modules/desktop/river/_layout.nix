{ v, ... }: ''
  riverctl default-layout rivertile
  rivertile -view-padding 4 -outer-padding 4 &

  riverctl map normal ${v.mod} H send-layout-cmd rivertile "main-ratio -0.05"
  riverctl map normal ${v.mod} L send-layout-cmd rivertile "main-ratio +0.05"
  riverctl map normal ${v.mod}+Shift H send-layout-cmd rivertile "main-count +1"
  riverctl map normal ${v.mod}+Shift L send-layout-cmd rivertile "main-count -1"
''
