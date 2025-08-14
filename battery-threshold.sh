#!/bin/bash

# Set battery charge thresholds
echo 65 > /sys/class/power_supply/BAT0/charge_start_threshold
echo 75 > /sys/class/power_supply/BAT0/charge_stop_threshold