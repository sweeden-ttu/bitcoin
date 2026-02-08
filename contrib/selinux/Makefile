# Build and install the bitcoind_testnet SELinux policy module
# Usage:
#   make            - compile the .pp module
#   sudo make install   - install the module and apply file contexts
#   sudo make uninstall - remove the module

MODULE = bitcoind_testnet
SHAREDIR ?= /usr/share/selinux/packages

all: $(MODULE).pp

$(MODULE).pp: $(MODULE).te $(MODULE).fc $(MODULE).if
	make -f /usr/share/selinux/devel/Makefile $(MODULE).pp

install: $(MODULE).pp
	semodule -i $(MODULE).pp
	restorecon -Rv /home/cursor/src/btc29/build/bin/ || true
	restorecon -Rv /home/cursor/src/btc29/testnet-datadir/ || true

uninstall:
	semodule -r $(MODULE) || true

clean:
	rm -rf tmp/ *.pp

.PHONY: all install uninstall clean
