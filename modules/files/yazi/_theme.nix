# Your theme.toml with the hex colors replaced by the terminal's ANSI names,
# so yazi follows whatever palette your terminal (foot) uses.
#   black/red/green/yellow/blue/magenta/cyan/gray = ANSI 0-7
#   darkgray = ANSI 8, white = ANSI 15, reset = terminal default
{
  mgr = {
    cwd = { fg = "gray"; };
    find_keyword = { fg = "yellow"; bold = true; };
    find_position = { fg = "yellow"; bg = "reset"; };
    symlink_target = { italic = true; };

    border_symbol = "│";
    border_style = { fg = "darkgray"; };

    marker_copied = { fg = "green"; bg = "green"; };
    marker_cut = { fg = "red"; bg = "red"; };
    marker_marked = { fg = "white"; bg = "white"; };
    marker_selected = { fg = "yellow"; bg = "yellow"; };

    count_copied = { fg = "black"; bg = "green"; };
    count_cut = { fg = "black"; bg = "red"; };
    count_selected = { fg = "black"; bg = "yellow"; };
  };

  indicator = {
    current = { fg = "black"; bg = "gray"; };
    preview = { underline = true; };
    padding = { open = "█"; close = "█"; };
  };

  tabs = {
    active = { fg = "black"; bg = "gray"; bold = true; };
    inactive = { fg = "gray"; bg = "black"; };
  };

  mode = {
    normal_main = { fg = "black"; bg = "gray"; bold = true; };
    normal_alt = { fg = "gray"; bg = "black"; };
    select_main = { fg = "black"; bg = "green"; bold = true; };
    select_alt = { fg = "green"; bg = "black"; };
    unset_main = { fg = "black"; bg = "red"; bold = true; };
    unset_alt = { fg = "red"; bg = "black"; };
  };

  status = {
    overall = { fg = "gray"; bg = "black"; };
    sep_left = { open = ""; close = ""; };
    sep_right = { open = ""; close = ""; };
    perm_type = { fg = "gray"; };
    perm_read = { fg = "white"; };
    perm_write = { fg = "yellow"; };
    perm_exec = { fg = "green"; };
    perm_sep = { fg = "darkgray"; };
  };

  input = { border = { fg = "gray"; }; };
  pick = { border = { fg = "gray"; }; };
  confirm = { border = { fg = "gray"; }; };
  cmp = { border = { fg = "gray"; }; };

  filetype.rules = [
    { url = "*/"; fg = "white"; bold = true; }
    { mime = "image/*"; fg = "yellow"; }
    { mime = "video/*"; fg = "yellow"; }
    { mime = "audio/*"; fg = "yellow"; }
    { mime = "application/zip"; fg = "red"; }
    { mime = "application/gzip"; fg = "red"; }
    { mime = "application/x-tar"; fg = "red"; }
    { mime = "application/x-7z-compressed"; fg = "red"; }
    { mime = "application/pdf"; fg = "blue"; }
    { url = "*"; fg = "reset"; }
  ];
}
