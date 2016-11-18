### I hate the use of () and tuples rather than the more Haskell friendly currying.

This is a JavaScript DSL. We keep as close as possible to what JavaScript does. Libraries on top of blank-canvas should use the typical Haskell style of function call.

### How do I stop others from logging onto my blank-canvas application?

By default, blank-canvas only accepts traffic from the local machine.

Further, you can set up a password-based authentication, using the **middleware** option,
and the authentication in `module Network.Wai.Middleware.HttpAuth`, in the **wai-extra** package,
<http://hackage.haskell.org/package/wai-extra>.

### Do you think blank-canvas would work with WebGL, for rich & fast graphics?

blank-canvas is a reflection of the standard (2D) HTML5 canvas. So no. 
But it should be possible to translate the ideas. blank-WebGL, anyone?

### How did you generated this wiki?

Using a [Shake](https://hackage.haskell.org/package/shake) script, or course. Even the wiki's on github are version controlled.

### When do I used `beginPath` and `endPath`?

From <http://stackoverflow.com/questions/22432036/do-i-have-to-have-the-content-beginpath-and-content-closepath>

 * `beginPath()` clears the old path so you can define a new one.

 * `closePath()` connects the first point with the last point [...]. 

`closePath()` effects stroke, not fill.


