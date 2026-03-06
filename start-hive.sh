#!/bin/bash
# Start Hive if not running

HIVE_DIR="/Users/twilson63/.openclaw/workspace/hive"
HIVE_LOG="/tmp/hive.log"
HIVE_PORT=3500

# Check if already running
if curl -s "http://127.0.0.1:$HIVE_PORT/health" > /dev/null 2>&1; then
    echo "Hive already running on port $HIVE_PORT"
    exit 0
fi

# Start Hive
cd "$HIVE_DIR" && PORT=$HIVE_PORT HIVE_DB_PATH=./data/hive.db ~/.bun/bin/bun run src/index.ts > "$HIVE_LOG" 2>&1 &
sleep 2

# Verify it started
if curl -s "http://127.0.0.1:$HIVE_PORT/health" > /dev/null 2>&1; then
    echo "Hive started successfully on port $HIVE_PORT"
    exit 0
else
    echo "Failed to start Hive"
    cat "$HIVE_LOG"
    exit 1
fi