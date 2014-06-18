### I hate the use of () and tuples rather than the more Haskell friendly currying.

This is a JavaScript DSL. We keep as close as possible to what JavaScript does. Libraries on top of blank-canvas should use the typical Haskell style of function call.

### Why is **size** in the `Canvas` monad?

Because we might support dynamic resizing, through a "resize" event, in the future.

### How do I stop others from logging onto my blank-canvas application?

By default, blank-canvas only accepts traffic from the local machine. Further, you can see up a password-based authentication, using `{ pass = "<PASSWORD>" }`. The domain is blank-canvas.




