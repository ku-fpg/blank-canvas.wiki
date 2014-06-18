**blank-canvas** is a set of bindings to the HTML5 Canvas API

[Hackage Documentation](https://hackage.haskell.org/package/blank-canvas)

The HTML5 Canvas operations are transliterations of the JavaScript API.
A good starting point is a [HTML5 Canvas Cheat Sheet](http://www.nihilogic.dk/labs/canvas_sheet/HTML5_Canvas_Cheat_Sheet.pdf),
the [HTML5 tutorials](http://www.html5canvastutorials.com/),
or the [Mozilla Canvas tutorial](https://developer.mozilla.org/en-US/docs/Web/Guide/HTML/Canvas_tutorial).

The `Canvas` monad forms a JavaScript/Canvas DSL, and we, where possible, stick to the JavaScript idioms. So a method call with no arguments takes a unit, a method call that takes 3 JavaScript numbers will take a 3-tuple of Floats, etc. When there is a var-args JavaScript function, we use lists, as needed (it turns out that all var-args functions take a variable number of JavaScript numbers.)

Here are the main `Canvas` monadic functions, in both JavaScript and Haskell.

### Canvas element

| JavaScript           | Haskell Idiom              |
|----------------------|----------------------------|
| unsigned long **width**       |  (width,_) <- size |
| unsigned long **height**      |  (_,height) <- size |


size :: Canvas (Float, Float)


Typical usage is

  (width,height) <- size
  ... (width and height are now defined) ...
Note that this call always returns the same values; we do not support dynamic re-sizing.

| JavaScript             | Haskell Type       |
|------------------------|--------------------|
| string **toDataURL**() | () -> Canvas Text  |


### 2D Context

| JavaScript           | Haskell Type               |
|----------------------|----------------------------|
| void **save**()          |  () -> Canvas ()           |
| void **restore**()       |  () -> Canvas ()           |

### Transformation

| JavaScript           | Haskell Type               |
|----------------------|----------------------------|
| void **scale**(float x,float y) | (Float, Float) -> Canvas () |
| void **rotate**(float angle)						    | Float -> Canvas () |
| void **translate**(float x,float y)  			      	    | (Float, Float) -> Canvas () |
| void **transform**(float m11, float m12, float m21, float m22, float dx, float dy) 	    | (Float, Float, Float, Float, Float, Float) -> Canvas () |
| void **setTransform**(float m11, float m12,float m21, float m22, float dx, float dy) 	    | (Float, Float, Float, Float, Float, Float) -> Canvas () |

### Image drawing

| JavaScript           | Haskell Type               |
|----------------------|----------------------------|
| void **drawImage**(Object image, float dx, float dy, [Optional] float dw, float dh) | Image image => (image, [Float]) -> Canvas () |
| void **drawImage**(Object image, float sx, float sy, float sw, float sh, float dx, float dy, float dw, float dh) | Image image => (image, [Float]) -> Canvas () |

