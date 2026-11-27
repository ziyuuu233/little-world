@echo off
cd /d "%~dp0"
echo Starting local server for Little World ...
echo Keep this window open while you use the page.
start "" "http://127.0.0.1:8801/index.html"
python -m http.server 8801 --bind 127.0.0.1
if errorlevel 1 (
  py -3 -m http.server 8801 --bind 127.0.0.1
)
pause
