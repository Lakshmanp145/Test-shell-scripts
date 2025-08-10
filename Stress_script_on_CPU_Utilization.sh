#!/bin/bash

max_load=90
step_size=30
step_duration=60
duration=1800

echo "Starting gradual CPU load increase..."

for load in $(seq 0 $step_size $max_load); do
    echo "Applying ${load}% CPU load..."
    stress-ng --cpu 1 --cpu-load $load --timeout ${step_duration}s --cpu-method matrixprod --oom-avoid
    sleep 2
done

echo "Maintaining ${max_load}% CPU load for ${duration}s..."
stress-ng --cpu 1 --cpu-load $max_load --timeout ${duration}s --cpu-method matrixprod --oom-avoid

echo "CPU load test completed."
