build::
	cabal sandbox init
	cabal install --dependencies-only
	cabal configure
	cabal build
