export PATH="$PATH:$HOME/.gno/bin"
ADDR=$(gnokey list | grep -oE 'g1[a-z0-9]{38}' | head -n1)
echo "Your Gno address: $ADDR"

echo "--- Onyx Testnet Balance ---"
gnokey query bank/balances/$ADDR -remote https://rpc.latest.testnets.gno.land:443

echo "--- Mainnet Balance ---"
gnokey query bank/balances/$ADDR -remote https://rpc.gno.land:443