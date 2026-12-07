#!/usr/bin/env bash
# Build script for "Astral Age Sprint: One Minute of Star Magic".
# Makes video.mp4 (1080x1920, H.264 + AAC, 60 s) from the 8 original
# stills in assets/shotN.webp, then the keyframes.jpg sheet with the
# exact commands from the competition rules. Run from the repo root.
set -euo pipefail
cd "$(dirname "$0")"

FPS=30
SEG=8            # seconds per shot segment (before crossfades)
XF=0.5           # crossfade seconds between shots
W=1080; H=1920

mkdir -p build

# 1. Animate each still with a slow Ken Burns zoom (zoompan), 8 s each.
for n in 1 2 3 4 5 6 7 8; do
  [ -s "build/seg${n}.mp4" ] && continue  # reuse segment already rendered from the same still
  ffmpeg -v error -y -i "assets/shot${n}.webp" \
    -vf "scale=2160:3840,zoompan=z='1+0.10*on/239':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=240:s=${W}x${H}:fps=${FPS},format=yuv420p" \
    -frames:v 240 -c:v libx264 -preset medium -crf 20 "build/seg${n}.mp4"
done

# 2. Crossfade the 8 segments into one 60.5 s stream, then trim to 60 s.
#    Offsets: shot k starts at 7.5*(k-1); total = 8 + 7*7.5 = 60.5 s.
XFILT="[0:v][1:v]xfade=transition=fade:duration=${XF}:offset=7.5[x1];"
XFILT+="[x1][2:v]xfade=transition=fade:duration=${XF}:offset=15[x2];"
XFILT+="[x2][3:v]xfade=transition=fade:duration=${XF}:offset=22.5[x3];"
XFILT+="[x3][4:v]xfade=transition=fade:duration=${XF}:offset=30[x4];"
XFILT+="[x4][5:v]xfade=transition=fade:duration=${XF}:offset=37.5[x5];"
XFILT+="[x5][6:v]xfade=transition=fade:duration=${XF}:offset=45[x6];"
XFILT+="[x6][7:v]xfade=transition=fade:duration=${XF}:offset=52.5,format=yuv420p[vout]"
ffmpeg -v error -y \
  -i build/seg1.mp4 -i build/seg2.mp4 -i build/seg3.mp4 -i build/seg4.mp4 \
  -i build/seg5.mp4 -i build/seg6.mp4 -i build/seg7.mp4 -i build/seg8.mp4 \
  -filter_complex "$XFILT" -map "[vout]" -t 60 -c:v libx264 -preset medium -crf 20 \
  build/video-only.mp4

# 3. Original ambient 80s New Age pad, synthesized with ffmpeg only:
#    a slow A-minor-ish pad (A2/E3/A3/C4/E4) with gentle tremolo and
#    echo "reverb", plus a soft high chime arpeggio (sine, slow tremolo).
ffmpeg -v error -y -f lavfi -i "sine=frequency=110:duration=60" \
  -f lavfi -i "sine=frequency=164.81:duration=60" \
  -f lavfi -i "sine=frequency=220:duration=60" \
  -f lavfi -i "sine=frequency=261.63:duration=60" \
  -f lavfi -i "sine=frequency=329.63:duration=60" \
  -f lavfi -i "sine=frequency=880:duration=60" \
  -filter_complex "[0:a]volume=0.16,tremolo=f=0.1:d=0.4[a0];[1:a]volume=0.13,tremolo=f=0.11:d=0.4[a1];[2:a]volume=0.12,tremolo=f=0.1:d=0.4[a2];[3:a]volume=0.10,tremolo=f=0.13:d=0.4[a3];[4:a]volume=0.08,tremolo=f=0.1:d=0.4[a4];[5:a]volume=0.05,tremolo=f=0.25:d=0.6,highpass=f=600[a5];[a0][a1][a2][a3][a4][a5]amix=inputs=6:normalize=0,aecho=0.8:0.7:120|300:0.35|0.2,volume=0.9,loudnorm=I=-16:TP=-1.5:LRA=11[aout]" \
  -map "[aout]" -t 60 -c:a aac -b:a 128k build/audio.m4a

# 4. Mux picture + sound.
ffmpeg -v error -y -i build/video-only.mp4 -i build/audio.m4a \
  -map 0:v -map 1:a -c:v copy -c:a copy -t 60 -movflags +faststart video.mp4

# 5. The keyframes sheet, exactly per the competition rules.
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 video.mp4)
for i in 0 1 2 3 4 5 6 7; do
  T=$(awk -v i=$i -v d="$D" 'BEGIN { printf "%.3f", (i + 0.5) * d / 8 }')
  ffmpeg -v error -y -ss "$T" -i video.mp4 -frames:v 1 \
    -vf "scale=248:441:force_original_aspect_ratio=decrease,pad=248:441:(ow-iw)/2:(oh-ih)/2:black" "build/still-$i.png"
done
ffmpeg -v error -y -i build/still-%d.png \
  -vf "tile=4x2:padding=4:color=black" -frames:v 1 -q:v 3 keyframes.jpg

ffprobe -v error -select_streams v:0 -show_entries stream=width,height,codec_name -of default=noprint_wrappers=1 video.mp4
ffprobe -v error -show_entries format=duration,size -of default=noprint_wrappers=1 video.mp4
ls -l video.mp4 keyframes.jpg
echo "BUILD OK"
