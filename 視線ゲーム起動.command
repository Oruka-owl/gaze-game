#!/bin/bash
# 視線ゲーム検証プロトをlocalhostで開く(カメラ許可のため)
cd "$(dirname "$0")"
PORT=8899
# 既存サーバーがあれば流用、なければ起動
if ! curl -s -o /dev/null "http://localhost:$PORT/gaze_spike.html" 2>/dev/null; then
  python3 -m http.server $PORT >/dev/null 2>&1 &
  sleep 1.5
fi
open -a "Google Chrome" "http://localhost:$PORT/gaze_spike.html"
echo "視線ゲーム検証を開きました → http://localhost:$PORT/gaze_spike.html"
echo "(このウィンドウは閉じてOK。カメラ許可ダイアログでOKを押してください)"
