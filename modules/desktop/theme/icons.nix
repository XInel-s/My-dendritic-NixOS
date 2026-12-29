{ inputs, ... }:
{
  flake.modules.nixos.icons = { pkgs, ... }: {
    environment.systemPackages = [
      (pkgs.stdenvNoCC.mkDerivation {
        pname = "pixora-icons";
        version = "git";
        src = inputs.pixora-icons;

        dontConfigure = true;
        dontBuild = true;
        dontFixup = true;

        installPhase = ''
          runHook preInstall
          mkdir -p $out/share/icons
          find . -name index.theme -not -path './.git/*' | while read -r f; do
            d=$(dirname "$f")
            if [ "$d" = "." ]; then name=pixora-icons; else name=$(basename "$d"); fi
            cp -r "$d" "$out/share/icons/$name"
          done
          runHook postInstall
        '';
      })
    ];
  };
}
