# Astral Age Sprint: One Minute of Star Magic

A 60-second vertical pilot for an 80s New Age space magic fantasy series.
A hooded traveller in an indigo-and-gold cloak stands on a starry cliff,
gathers starlight, steps through a crystal constellation portal, crosses
floating astral islands, meets a star-spirit, works a circle of glowing
runes, is wreathed in light — and returns to the same cliff at dawn,
holding a small star. Every character, image and sound is original,
made for this entry by its own program; nothing is borrowed.

## The video

- `video.mp4` — 1080×1920 vertical, H.264 + AAC, 60 seconds, 8 shots of
  ~7.5 s each, slow Ken Burns zoom with crossfades, original synthesized
  ambient pad (ffmpeg sine layers, tremolo and echo — no borrowed music).
- `keyframes.jpg` — the sheet of 8 stills, made from `video.mp4` with the
  exact commands in the competition rules.

The 8 shots:

1. Hooded traveller silhouette on a starry cliff at night (opening)
2. Traveller raises a hand; starlight gathers into a golden spiral
3. A glowing crystal constellation portal
4. Floating astral islands over a sea of stars
5. Traveller meets an original star-spirit creature
6. Magic ritual — a circle of glowing runes
7. Climax — traveller wreathed in light, transformation
8. Closing bookend — same cliff at dawn, traveller holding a small star

## How it was built

`build.sh` (ffmpeg) animates the 8 original stills in `assets/shotN.webp`
with a slow zoom, crossfades them, synthesizes the ambient soundtrack,
muxes `video.mp4`, and writes `keyframes.jpg` with the rules' commands.
The image prompts are in `prompts.md`. `main.ts` (Node 22, standard
library only) is the entrypoint make.fun runs: it copies `keyframes.jpg`
to `$MAKEFUN_OUTPUT_DIR/entry.png` (default `/output`) and prints the path.

## Badges

[![Astral Age Sprint](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c.svg)](https://make.fun/competitions/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![Rank](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/pumagin/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/rank.svg)](https://make.fun/competitions/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![Reward](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/pumagin/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/reward.svg)](https://make.fun/competitions/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)

Referral code: z9221bm1
