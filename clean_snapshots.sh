#!/bin/bash

echo "🧠 Starting local snapshots cleanup..."
echo "--------------------------------------"

snapshots=$(tmutil listlocalsnapshots / | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}-[0-9]{6}')

if [ -z "$snapshots" ]; then
  echo "✅ No local snapshots found!"
  exit 0
fi

total_freed=0

for snap in $snapshots; do
  echo "🔍 Snapshot: $snap"
  
  before=$(df / | tail -1 | awk '{print $4}')
  
  sudo tmutil deletelocalsnapshots "$snap" > /dev/null
  
  sleep 2
  
  after=$(df / | tail -1 | awk '{print $4}')
  
  diff=$((after - before))
  size_mb=$((diff / 1024))
  total_freed=$((total_freed + size_mb))
  
  echo "🧹 Freed: ${size_mb} MB"
  echo "------------------------"
done

echo "✅ All done. Total freed: ${total_freed} MB"

