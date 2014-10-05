The `Expr` data is a immutable expression.

````.Haskell
    data Expr (location :: Location) value where
      Value   :: a -> Expr location a
      Client  :: Unique -> Expr Client a  -- a handle to a client value
      Prim    :: Text   -> Expr location a

    instance Applicative (Expr Client) where -- okay
    instance Applicative (Expr Server) where -- questionable

````

Locations can be a Server or Client

````
    kind Location = Server | Client  -- closed
````

