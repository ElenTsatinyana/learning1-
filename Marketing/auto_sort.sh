WATCH_DIR="$HOME/Marketing"

inotifywait -m -e close_write "$WATCH_DIR" --format "%f" | while read FILE
do
    EXT="${FILE##*.}"
    case "$EXT" in
        pdf) mv "$WATCH_DIR/$FILE" "$WATCH_DIR/Printable/";;
        svg|ai|cdr) mv "$WATCH_DIR/$FILE" "$WATCH_DIR/Vector/";;
        jpg|gif|heic) mv "$WATCH_DIR/$FILE" "$WATCH_DIR/Image/";;
        doc|docx|odt) mv "$WATCH_DIR/$FILE" "$WATCH_DIR/Docs/";;
        *) echo "No rule for $FILE";;
    esac
done


