### I hate the use of () and tuples rather than the more Haskell friendly currying.

This is a JavaScript DSL. We keep as close as possible to what JavaScript does. Libraries on top of blank-canvas should use the typical Haskell style of function call.

### How do I stop others from logging onto my blank-canvas application?

By default, blank-canvas only accepts traffic from the local machine.

Further, you can set up a password-based authentication, using the **middleware** option,
and the authentication in `module Network.Wai.Middleware.HttpAuth`, in the **wai-extra** package,
<http://hackage.haskell.org/package/wai-extra>.





