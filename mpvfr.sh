#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: $0 /path/to/frames [fps]"
  exit 1
fi

if [ -z "$1" ]; then
  echo "Error: Please provide the path to the frames folder."
  echo "Usage: $0 /path/to/folder [FPS]"
  exit 1
fi

FRAME_DIR=$(realpath "$1")
FPS="${2:-60}" # 1/0.016 = 62.5 fps

xwinwrap -fs -b -nf -ni -ov -- \
  mpv mf://$FRAME_DIR/*.png \
  --mf-fps=$FPS \
  --loop \
  --no-audio \
  -wid WID \
  --panscan=1.0
