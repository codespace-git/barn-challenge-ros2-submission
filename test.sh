#!/bin/bash


LOG_DIR="$HOME/barn_logs"
mkdir -p "$LOG_DIR"

SUMMARY_FILE="$LOG_DIR/summary.csv"
echo "world_idx,status,time_sec,nav_metric" > "$SUMMARY_FILE"

for i in $(seq 0 299); do
    
    echo ">>> Running world_idx: $i"
   

    LOG_FILE="$LOG_DIR/world_${i}.log"

    
    ros2 launch jackal_helper BARN_runner.launch.py world_idx:=$i 2>&1 | tee "$LOG_FILE"

   
    if grep -q "Navigation succeeded" "$LOG_FILE"; then
        STATUS="SUCCESS"
        TIME=$(grep "Navigation succeeded" "$LOG_FILE" | grep -oP 'time \K[0-9.]+')
    elif grep -q "Navigation timeout" "$LOG_FILE"; then
        STATUS="TIMEOUT"
        TIME=$(grep "Navigation timeout" "$LOG_FILE" | grep -oP 'time \K[0-9.]+')
    elif grep -qi "collision" "$LOG_FILE"; then
        STATUS="COLLISION"
        TIME="NA"
    else
        STATUS="UNKNOWN"
        TIME="NA"
    fi

    METRIC=$(grep "Navigation metric" "$LOG_FILE" | grep -oP 'metric: \K[0-9.]+')

    echo "$i,$STATUS,$TIME,$METRIC" >> "$SUMMARY_FILE"

    echo ">>> world_idx $i done: status=$STATUS time=$TIME metric=$METRIC"

   
    sleep 3

    
    pkill -9 -f "gz sim" 2>/dev/null
    pkill -9 -f "ros2 launch" 2>/dev/null
    sleep 2
done


echo "All 300 runs complete. Summary saved to $SUMMARY_FILE"
