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

## Quick Start (Ubuntu 22.04 x64)

### One-Line Auto Install & Run
Run this single command to install required dependencies, download the `v1.0.0` release, configure both mainnet seed nodes, and start the daemon:

```bash
curl -sL https://githubusercontent.com | bash
```

### Manual Installation
1. Install runtime libraries and download `antit-1.0.0-linux64.tar.gz` from the Releases section (`https://github.com/0Ieg/antiT/releases`):

```bash
sudo apt-get update && sudo apt-get install -y libboost-system1.74.0 libboost-filesystem1.74.0 libboost-program-options1.74.0 libboost-thread1.74.0 libboost-chrono1.74.0 libevent-2.1-7 libevent-pthreads-2.1-7 libdb5.3++ libzmq5 libminiupnpc17
mkdir -p ~/antit-node ~/.raven && cd ~/antit-node
tar -xzf antit-1.0.0-linux64.tar.gz && chmod +x ravend raven-cli
```

2. Create `~/.raven/raven.conf` with both mainnet seed nodes:

```ini
rpcuser=antituser
rpcpassword=change_this_strong_password
server=1
listen=1
port=36072
addnode=195.208.113.215:36072
addnode=89.104.65.48:36072
```

3. Start the daemon and check synchronization status:

```bash
./ravend -daemon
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

### GPU Mining (Official Solo Pool — No Node Required)
You can mine directly with your NVIDIA or AMD GPU using standard KawPoW miners (**WildRig Multi**, **lolMiner**, **T-Rex**, **GMiner**) without downloading the blockchain. 100% of the block reward (`0.0025 ANTIT`) goes directly to your `A...` address:

* **Stratum URL:** `stratum+tcp://194.58.103.185:3333`
* **User:** `YOUR_ANTIT_ADDRESS.worker1`
* **Password:** `x`

**WildRig Multi example:**
```bash
wildrig.exe --algo kawpow --url stratum+tcp://194.58.103.185:3333 --user YOUR_ANTIT_ADDRESS.worker1 --pass x
```

**lolMiner example:**
```bash
lolMiner.exe --algo KAWPOW --pool 194.58.103.185:3333 --user YOUR_ANTIT_ADDRESS.worker1
```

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