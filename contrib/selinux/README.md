# SELinux Policy for Bitcoin Core (testnet)

Custom SELinux policy module that confines `bitcoind`, `bitcoin-qt`, and the
test binaries (`test_bitcoin`, `test_bitcoin-qt`) into dedicated domains.

## Types

| Type | Purpose |
|---|---|
| `bitcoind_t` | Daemon process (`bitcoind`) |
| `bitcoind_exec_t` | Daemon binary |
| `bitcoind_qt_t` | GUI process (`bitcoin-qt`) |
| `bitcoind_qt_exec_t` | GUI binary |
| `bitcoind_test_t` | Test process (`test_bitcoin`, `test_bitcoin-qt`) |
| `bitcoind_test_exec_t` | Test binaries |
| `bitcoind_var_t` | Data directory (blocks, chainstate, wallets, cookie) |
| `bitcoind_conf_t` | Configuration files (`bitcoin.conf`) |
| `bitcoind_log_t` | Log files (`debug.log`) |
| `bitcoind_runtime_t` | PID files |

## Build

Requires `selinux-policy-devel` and `checkpolicy`:

```bash
sudo dnf install selinux-policy-devel checkpolicy
cd contrib/selinux
make
```

## Install

```bash
sudo make install
```

This loads the module with `semodule -i` and runs `restorecon` on the binary
and data directories to apply the file contexts defined in `bitcoind_testnet.fc`.

## Uninstall

```bash
sudo make uninstall
```

## File contexts

The `.fc` file defines contexts for the btc29 build tree at
`/home/cursor/src/btc29`. If your repo lives elsewhere, edit
`bitcoind_testnet.fc` and adjust the paths before building.

System-wide install paths (`/usr/bin/bitcoind`, `/var/lib/bitcoind`,
`/etc/bitcoin`, `/run/bitcoind`) are also covered for production use.

## Verifying

After installing, check that contexts are applied:

```bash
ls -Z /home/cursor/src/btc29/build/bin/bitcoind
ls -Z /home/cursor/src/btc29/testnet-datadir/
```

Check for denials in permissive mode:

```bash
sudo setenforce 0          # permissive
sudo ausearch -m avc -ts recent
```

Once no denials appear during normal operation and tests, switch to enforcing:

```bash
sudo setenforce 1
```
