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

````
    get :: Remote a -> Canvas a
    pure :: a -> Remote a
````







