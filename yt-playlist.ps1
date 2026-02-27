# USAGE:
# 1. Install yt-dlp on your system (https://github.com/yt-dlp/yt-dlp)
# 2. Run ./yt-playlist.ps1
# 3. Enter a youtube playlist URL ex. https://www.youtube.com/watch?v=H_VFO2kYRlU&list=OLAK5uy_ml_yiV4WlN1aUxJmx_EcZ1Jy5nc98ZKqI
# 4. Your music will be downloaded in a form that gets most of the metadata you need for a smooth listening experience
 
$playlist = Read-Host "Enter the playlist URL"
yt-dlp $playlist -x `
    --audio-format mp3 --audio-quality 0 `
    -f bestaudio `
    -o "%(playlist_title)s/%(playlist_index)s - %(title)s.%(ext)s" `
    --embed-thumbnail --add-metadata --embed-metadata `
    --parse-metadata "playlist_index:%(track_number)s" `
    --windows-filenames `
