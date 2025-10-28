#!/usr/bin/env bash
# LAB-ONLY benign process activity: spawn and kill shell quickly to generate process events.
# This is NOT a real reverse shell. Intended to create Sysmon ProcessCreate noise.
for i in {1..5}; do
  bash -c 'echo lab-noise' >/dev/null 2>&1
  sleep 0.3
done
echo "Lab process noise generated."
