#!/usr/bin/env bash
# Mine testnet blocks to a given address. Use an address from the GUI wallet
# (Receive tab -> New address). The daemon must be running (bitcoind-testnet service)
# and use the same datadir as this script.
#
# Usage: ./contrib/testnet-miner.sh <address> [num_blocks] [interval_seconds]
# If interval_seconds > 0, mines repeatedly every interval_seconds; otherwise mines once.
# Example: ./contrib/testnet-miner.sh tb1q... 1 60   # mine 1 block every 60 seconds to GUI wallet

set -e
BTC29="$(dirname "$(dirname "$(realpath "$0")")")"
DATADIR="${BTC29}/testnet-datadir"
CLI="${BTC29}/build/bin/bitcoin-cli"
ADDR="${1:?Usage: $0 <testnet_address> [num_blocks=1] [interval_seconds=0]}"
NBLOCKS="${2:-1}"
INTERVAL="${3:-0}"

mine() {
  "$CLI" -testnet -datadir="$DATADIR" generatetoaddress "$NBLOCKS" "$ADDR"
}

if [[ "$INTERVAL" -gt 0 ]]; then
  while true; do
    mine
    sleep "$INTERVAL"
  done
else
  mine
fi
