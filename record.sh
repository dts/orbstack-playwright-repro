#!/bin/bash
# Records the repro as:
# 1. Terminal log with timestamps (repro-output.txt)
# 2. Screen recording (repro-video.mov) - captures the terminal + Chrome windows

OUTPUT_DIR="$(cd "$(dirname "$0")" && pwd)"
VIDEO_FILE="$OUTPUT_DIR/repro-video.mov"
LOG_FILE="$OUTPUT_DIR/repro-output.txt"

echo "Starting screen recording..."
echo "(Recording will capture the full screen including Chrome windows)"

# Start screen recording in background
screencapture -v -C "$VIDEO_FILE" &
RECORD_PID=$!
sleep 2

echo "Running reproduction script..."
echo ""

# Run the repro and tee to log
bash "$OUTPUT_DIR/repro.sh" 2>&1 | tee "$LOG_FILE"

echo ""
echo "Stopping screen recording..."
sleep 2
kill $RECORD_PID 2>/dev/null
wait $RECORD_PID 2>/dev/null

echo ""
echo "Recording saved:"
echo "  Video: $VIDEO_FILE"
echo "  Log:   $LOG_FILE"
