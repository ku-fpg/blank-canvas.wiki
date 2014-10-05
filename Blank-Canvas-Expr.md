The `Expr` data is a constant expression.

````.Haskell
    data Expr (location :: Location) value where
      Value :: a -> Expr location a
````

Locations can be a Server or Client

````
    kind Location = Server | Client
````

