#!/usr/bin/env bash
set -e

echo "=== [1/4] Installing required dependencies for antiT (ANTIT) ==="
sudo apt-get update -y
sudo apt-get install -y curl tar openssl libboost-system1.74.0 libboost-filesystem1.74.0 libboost-program-options1.74.0 libboost-thread1.74.0 libboost-chrono1.74.0 libevent-2.1-7 libevent-pthreads-2.1-7 libdb5.3++ libzmq5 libminiupnpc17

echo "=== [2/4] Downloading antiT v1.0.0 release ==="
mkdir -p ~/antit-node ~/.raven
cd ~/antit-node
curl -fL "https://github.com" -o antit-1.0.0-linux64.tar.gz
tar -xzf antit-1.0.0-linux64.tar.gz
chmod +x ravend raven-cli

if [ ! -f ~/.raven/raven.conf ]; then
  echo "=== [3/4] Creating ~/.raven/raven.conf ==="
  cat <<EOF > ~/.raven/raven.conf
rpcuser=antituser
rpcpassword=$(openssl rand -hex 16)
server=1
listen=1
port=36072
addnode=195.208.113.215:36072
addnode=89.104.65.48:36072
EOF
fi

echo "=== [4/4] Starting antiT node ==="
./ravend -daemon
sleep 4
./raven-cli getblockchaininfo

echo ""
echo "=========================================================="
echo " antiT node is up and running in ~/antit-node!"
echo "----------------------------------------------------------"
echo " 1. Backup 12 words:  ~/antit-node/raven-cli getmywords"
echo " 2. Get new address:  ~/antit-node/raven-cli getnewaddress"
echo " 3. Start CPU mining: while true; do ~/antit-node/raven-cli generatetoaddress 1 YOUR_ADDRESS; done"
echo "=========================================================="