#!/usr/bin/env bash

set -euo pipefail

read -r -p "Enter the principal amount: " principal
read -r -p "Enter the rate of interest (%): " rate
read -r -p "Enter the time period (years): " time

if ! awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN {
  valid_number = "^[0-9]+([.][0-9]+)?$"
  exit !(p ~ valid_number && r ~ valid_number && t ~ valid_number)
}'; then
  printf '%s\n' "Error: principal, rate, and time must be non-negative numbers." >&2
  exit 1
fi

awk -v principal="$principal" -v rate="$rate" -v time="$time" 'BEGIN {
  interest = principal * rate * time / 100
  printf "Simple interest: %.2f\n", interest
  printf "Total amount: %.2f\n", principal + interest
}'
