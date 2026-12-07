#!/bin/bash

declare -A success
declare -A failed
declare -A total
declare -A succ_time

max_time=0
max_user=""
current_run=0
longest_run=0
start_id=""
best_start=""
best_end=""

while IFS=: read -r id user operation status time
do
    total[$user]=$(( ${total[$user]:-0} + 1 ))

    if [ "$status" = "SUCCESS" ]; then
        success[$user]=$(( ${success[$user]:-0} + 1 ))
        succ_time[$user]=$(( ${succ_time[$user]:-0} + time ))
    else
        failed[$user]=$(( ${failed[$user]:-0} + 1 ))

        current_run=$((current_run+1))

        if [ $current_run -eq 1 ]; then
            start_id=$id
        fi

        if [ $current_run -gt $longest_run ]; then
            longest_run=$current_run
            best_start=$start_id
            best_end=$id
        fi
    fi

    if [ "$status" = "SUCCESS" ]; then
        current_run=0
    fi

done < system.log

echo "User-wise counts:"

for user in "${!total[@]}"
do
    echo "$user: Success=${success[$user]:-0}, Failed=${failed[$user]:-0}"
done

echo
echo "Highest successful execution time:"

for user in "${!total[@]}"
do
    if [ "${succ_time[$user]:-0}" -gt "$max_time" ]; then
        max_time=${succ_time[$user]:-0}
        max_user=$user
    fi
done

echo "$max_user = $max_time seconds"

echo
echo "Users with failures greater than 40%:"

for user in "${!total[@]}"
do
    if (( failed[$user] * 100 > total[$user] * 40 )); then
        echo "$user"
    fi
done

echo
echo "Longest consecutive FAILED run:"
echo "Length: $longest_run"
echo "Starting ID: $best_start"
echo "Ending ID: $best_end"
