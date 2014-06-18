### I hate the use of () and tuples rather than the more Haskell friendly currying.

This is a JavaScript DSL. We keep as close as possible to what JavaScript does. Libraries on top of blank-canvas should use the typical Haskell style of function call.

### Why is **size** in the `Canvas` monad?

Because we might support dynamic resizing, through a "resize" event, in the future.

