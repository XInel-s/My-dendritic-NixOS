{
  mgr.prepend_keymap = [
    { on = "l"; run = "plugin smart-enter"; desc = "Enter the folder or open the file"; }
    { on = "<Enter>"; run = "plugin smart-enter"; desc = "Enter the folder or open the file"; }
    { on = "T"; run = "plugin toggle-pane -- max-preview"; desc = "Maximize/restore the preview"; }
    { on = "F"; run = "plugin smart-filter"; desc = "Smart filter"; }
    { on = [ "c" "m" ]; run = "plugin chmod"; desc = "Change permissions (chmod)"; }
    { on = [ "c" "y" ]; run = ''shell -- for path in %s; do echo "file://$path"; done | wl-copy -t text/uri-list''; desc = "Copy file to the clipboard (Wayland)"; }
  ];
}
