{ config, ... }:
let
  c = config.theme;
in
{
  flake.modules.nixos.river = { pkgs, ... }: {
    fonts.packages = [ pkgs.terminus_font pkgs.terminus_font_ttf ];
  };

  flake.modules.homeManager.river = { ... }: {
    programs.waybar.style = ''
      * {
        font-family: "Terminus (TTF)";
        font-size: 16px;
        border: none;
        border-radius: 0;
        min-height: 0;
        min-width: 0;
        margin: 0;
        padding: 0;
        box-shadow: none;
        text-shadow: none;
      }

      window#waybar { background: #${c.bar}; color: #${c.bg}; }

      #tags, #custom-sep, #tray, #pulseaudio, #network, #clock {
        background: #${c.bg};
      }

      #tags button { padding: 0 5px; background: transparent; color: #${c.bar}; }
      #tags button.occupied { color: #${c.light}; }
      #tags button.focused { background: #${c.bar}; color: #${c.bg}; }
      #tags button.urgent { background: #${c.accent}; color: #${c.bg}; }
      #tags button:hover { background: #${c.dim}; }

      #custom-sep { padding: 0 5px; color: #${c.fg}; }

      /* título sobre a barra lavanda */
      #window { padding: 0 8px; color: #${c.bg}; }

      #tray, #pulseaudio, #network, #clock { padding: 0 8px; color: #${c.fg}; }
      #pulseaudio, #network { border-right: 1px solid #${c.dim}; }
      #clock { color: #${c.light}; }
      #pulseaudio.muted, #network.disconnected { color: #${c.dim}; }
    '';

    programs.bemenu.settings = {
      prompt = "run";
      ignorecase = true;
      line-height = 18;
      fn = "Terminus (TTF) 12";
      border = 0;

      tb = "#${c.bar}";  tf = "#${c.bg}";
      fb = "#${c.bg}";   ff = "#${c.bar}";
      nb = "#${c.bg}";   nf = "#${c.bar}";
      ab = "#${c.bg}";   af = "#${c.bar}";
      hb = "#${c.bar}";  hf = "#${c.bg}";
      sb = "#${c.bar}";  sf = "#${c.bg}";
    };

    xdg.configFile."mako/config".text = ''
      font=Terminus (TTF) 12
      background-color=#${c.bg}
      text-color=#${c.fg}
      border-color=#${c.accent}
      border-size=2
      border-radius=0
      default-timeout=5000
    '';
  };
}
