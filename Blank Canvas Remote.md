The `Remote` data is a immutable remote expression.

````.Haskell
    data Remote :: * -> * where
      Value   :: a      -> Remote a
      Remote  :: Unique -> Remote a  -- a handle to a client value
      Prim    :: Text   -> Remote a

    instance Applicative Remote where -- okay

````

Locations can be a Server or Client

````
    kind Location = Server | Client  -- closed
````

