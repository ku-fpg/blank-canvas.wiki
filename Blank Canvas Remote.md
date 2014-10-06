The `Remote` data is a immutable remote expression.

````.Haskell
    data Remote :: * -> * where
      Value   :: a      -> Remote a
      Remote  :: Unique -> Remote a  -- a handle to a client value
      Prim    :: Text   -> Remote a

    instance Applicative Remote where
````

The idea is that *all* commands that return values return Remote values.

````.Haskell
    isPointInPath :: () -> Canvas (Remote Bool)
````

Then we have some commands that operate over `Remote`

````.Haskell
    get :: Remote a -> Canvas a
    pure :: a -> Remote a
````

And then we can add some control flow commands.

````.Haskell
   ifB :: (Remote Bool) -> Canvas (Remote a) -> Canvas (Remote a) -> Canvas (Remote a)
   whileB :: a -> (Remote a -> Remote Bool) -> (Remote a -> Canvas (Remote a)) -> Canvas (Remote a)
````

This might also help us support `requestAnimationFrame`.






