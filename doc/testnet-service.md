# Testnet background service and mining to GUI wallet

After the build and tests succeed, you can run Bitcoin Core on testnet as a background service and mine blocks to a wallet opened in the GUI.

## 1. Install and start the testnet service

From the btc29 repo root:

```bash
mkdir -p ~/.config/systemd/user
# Replace /home/cursor with your actual home if different
sed 's|/home/cursor/src/btc29|'"$(realpath .)"'|g' contrib/init/bitcoind-testnet.service > ~/.config/systemd/user/bitcoind-testnet.service
systemctl --user daemon-reload
systemctl --user enable --now bitcoind-testnet.service
```

Check that it is running:

```bash
systemctl --user status bitcoind-testnet.service
./build/bin/bitcoin-cli -testnet -datadir=./testnet-datadir getblockchaininfo
```

## 2. Run the GUI on testnet (same node)

Use the **same datadir** so the GUI talks to the background daemon and uses the same wallets:

```bash
./build/bin/bitcoin-qt -testnet -datadir=./testnet-datadir
```

Create or open a wallet in the GUI, then go to **Receive**: create a new receiving address. You will use this address for mining.

## 3. Mine to the GUI wallet

In a terminal, run the miner script with the address from the GUI (and optionally how many blocks per run and the interval in seconds for repeated mining):

```bash
chmod +x contrib/testnet-miner.sh
./contrib/testnet-miner.sh <your_testnet_address> 1 60
```

Example: mine one block every 60 seconds to address `tb1q...`:

```bash
./contrib/testnet-miner.sh tb1qxy2kgdygjrsqtzq2n0yrf2493p83kkfjhx0wlh 1 60
```

Coins will appear in the GUI wallet after the daemon mines blocks to that address (maturity: 100 blocks on testnet).

## Files

- **testnet-datadir/** – Data directory for testnet (blocks, chainstate, wallets, cookie).
- **testnet-datadir/bitcoin.conf** – testnet and server options.
- **contrib/init/bitcoind-testnet.service** – systemd user unit for the daemon.
- **contrib/testnet-miner.sh** – Script that calls `generatetoaddress` (once or in a loop).

## Stop the service

```bash
systemctl --user stop bitcoind-testnet.service
```

To disable starting at login:

```bash
systemctl --user disable bitcoind-testnet.service
```
