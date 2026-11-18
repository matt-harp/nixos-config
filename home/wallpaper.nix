{ pkgs, ... }:
let
  wallpaper = ../wallpaper/mountain-with-snow.jpg;
  awww = "${pkgs.awww}/bin";
in
{
  home.packages = [ pkgs.awww ];

  # niri doesn't draw wallpapers itself, so run awww alongside the session.
  # `--resize crop` scales the image to cover each output while preserving its
  # aspect ratio, so outputs that aren't 16:9 are filled instead of letterboxed.
  programs.niri.settings.spawn-at-startup = [
    {
      sh = ''
        ${awww}/awww-daemon &
        i=0
        until ${awww}/awww img --resize crop --transition-type none ${wallpaper}; do
          i=$((i + 1))
          if [ "$i" -ge 50 ]; then
            echo "failed to set wallpaper" >&2
            exit 1
          fi
          ${pkgs.coreutils}/bin/sleep 0.1
        done
        # Keep the shell (and therefore awww-daemon) alive for the session.
        wait
      '';
    }
  ];
}
