#!/bin/bash
set -e
JOB="${1:-video-1}"
mkdir -p output
echo "Render job: $JOB"
# Contoh: gabung klip di input/ jadi satu mp4
# Ganti perintah ini sesuai job (concat, timelapse, dsb)
if ls input/*.mp4 >/dev/null 2>&1; then
  printf "file '%s'\n" input/*.mp4 > /tmp/list.txt
  ffmpeg -y -f concat -safe 0 -i /tmp/list.txt -c copy "output/${JOB}.mp4"
else
  echo "Tidak ada input/*.mp4 — taruh klip dulu di input/"
  exit 1
fi
