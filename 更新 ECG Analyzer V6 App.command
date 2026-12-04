#!/bin/bash
# 修改 ecg_app.py 之後，雙擊這個檔案，把最新程式放進 ECG Analyzer V6.app
DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="$DIR/ecg_app.py"
updated=0
for APP in "$DIR/ECG Analyzer V6.app" "/Applications/ECG Analyzer V6.app" "$HOME/Applications/ECG Analyzer V6.app"; do
    if [ -d "$APP" ]; then
        cp "$SRC" "$APP/Contents/Resources/ecg_app.py" && echo "✅ 已更新：$APP" && updated=1
    fi
done
[ $updated -eq 0 ] && echo "❌ 找不到 ECG Analyzer V6.app"
sleep 2
