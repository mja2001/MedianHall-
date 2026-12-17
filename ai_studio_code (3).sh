# 1. Open Round #1
gnokey maketx call -pkgpath "gno.land/r/$ADDR/medianhall" \
  -func OpenRound -args "plurality" -args "Best Gno superpower?" \
  -args "Deterministic Go,gnoweb Render,Interrealm" -args "10" -args "10" \
  -gas-fee 10000ugnot -gas-wanted 5000000 \
  -chainid onyx-1 -remote https://rpc.latest.testnets.gno.land:443 dev

# 2. Compute your commit hash
gnokey query vm/qeval -remote https://rpc.latest.testnets.gno.land:443 \
  -data "gno.land/r/$ADDR/medianhall.PreviewCommit(\"$ADDR\",1,\"gnoweb Render\",\"tavern2026\")"