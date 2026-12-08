# antiT (ANTIT)

**antiT (ANTIT)** is a decentralized, ASIC-resistant Proof-of-Work cryptocurrency built for fair CPU and GPU mining, predictable low-inflation supply, and long-term network sustainability.

---

## Key Features

- **ASIC-Resistant Mining (KawPoW):** Uses the memory-hard KawPoW algorithm with dynamic pseudo-random math operations, keeping mining accessible for consumer GPUs and CPUs.
- **Scarce Fixed Supply:** Strictly capped at **1,000,000 ANTIT** with zero halving shocks and a steady, predictable emission rate of **1 ANTIT per day**.
- **Fast Difficulty Adaptation (DGW-180):** Dark Gravity Wave recalculates mining difficulty on every single block based on the last 180 blocks, protecting the network from hashrate spikes and sudden drops.
- **Native Asset Support:** Built on a proven UTXO codebase supporting decentralized asset creation and transfers directly on-chain.

---

## Technical Specifications

| Parameter | Value |
| :--- | :--- |
| **Coin Name** | antiT |
| **Ticker** | `ANTIT` |
| **Consensus Algorithm** | Proof-of-Work (`KawPoW`) |
| **Block Time** | `216 seconds` (~400 blocks per day) |
| **Block Reward** | `0.0025 ANTIT` (~1 ANTIT per day) |
| **Halving** | None (constant emission until max supply) |
| **Maximum Supply** | `1,000,000 ANTIT` |
| **Genesis Premine** | `72 ANTIT` (0.0072% of max supply) |
| **Address Prefix** | `A` |
| **P2P Port** | `36072` |
| **Difficulty Retargeting** | Dark Gravity Wave (`DGW-180`) |

---

## Quick Start (Linux x64)

### 1. Download Prebuilt Binaries
Download the latest release (`antit-1.0.0-linux64.tar.gz`) from the [Releases](https://github.com/0Ieg/antiT) page and extract it:

```bash
mkdir -p ~/antit-node && cd ~/antit-node
tar -xzf antit-1.0.0-linux64.tar.gz
chmod +x ravend raven-cli
```

### 2. Configure and Run the Node
Create the data directory and copy the included configuration file (`raven.conf`):

```bash
mkdir -p ~/.raven
cp raven.conf ~/.raven/raven.conf
```

Make sure `~/.raven/raven.conf` contains your RPC credentials and seed node:

```ini
rpcuser=antituser
rpcpassword=change_this_strong_password
server=1
listen=1
port=36072
addnode=195.208.113.215:36072
addnode=89.104.65.48:36072
```

Start the daemon in the background:

```bash
./ravend -daemon
```

Check synchronization status:

```bash
./raven-cli getblockchaininfo
```

---

## Wallet & Solo Mining

### Generate a New Wallet & Address
> **Security Note:** Always write down your 12-word recovery phrase on paper and keep it offline.

```bash
./raven-cli getmywords
./raven-cli getnewaddress
```

### Solo Mining (CPU)
You can mine directly to your `A...` address using the built-in miner:

```bash
while true; do ./raven-cli generatetoaddress 1 YOUR_ANTIT_ADDRESS; done
```

*(For GPU mining with WildRig Multi or kawpowminer, connect via a local KawPoW Stratum proxy pointed to your running `ravend` RPC port).*

---

## Building from Source (Ubuntu 22.04)

```bash
sudo apt-get update && sudo apt-get install -y build-essential libtool autotools-dev automake pkg-config bsdmainutils python3 libssl-dev libevent-dev libboost-all-dev libdb++-dev libminiupnpc-dev libzmq3-dev
git clone https://github.com/0Ieg/antiT.git
cd antiT
./autogen.sh
./configure --without-gui --disable-tests --disable-bench
make -j$(nproc)
```

---

## License

Released under the terms of the MIT License. See [COPYING](COPYING) for more information.