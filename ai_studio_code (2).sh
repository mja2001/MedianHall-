gnokey maketx addpkg \
  -pkgpath "gno.land/p/$ADDR/schelling" \
  -pkgdir ./p/schelling \
  -gas-fee 10000ugnot -gas-wanted 10000000 -max-deposit 5000000ugnot \
  -chainid onyx-1 -remote https://rpc.latest.testnets.gno.land:443 dev

gnokey maketx addpkg \
  -pkgpath "gno.land/r/$ADDR/medianhall" \
  -pkgdir ./r/medianhall \
  -gas-fee 10000ugnot -gas-wanted 10000000 -max-deposit 5000000ugnot \
  -chainid onyx-1 -remote https://rpc.latest.testnets.gno.land:443 dev