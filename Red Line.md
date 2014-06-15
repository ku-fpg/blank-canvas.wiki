This is our first example, a single red line.

Import the library, then call `blankCanvas` to initiate a web service. For each blank-canvas page requested,
the second argument of `blankCanvas` is invoked with a session-specific `context`.

The web address is typically http://localhost:3000/

In this example, we `send` to session-specific page commands to draw a red line by
 * Placing the start of a path at (50,50)
 * Adding a line to (200,100)
 * Setting the line width to 10
 * Setting the stroke style (color) to red
 * Finally, performing these commands on our canvas, using `stroke`.

[[images/Red_Line.png]]

````Haskell
module Main where

import Graphics.Blank                     -- import the blank canvas

main = blankCanvas 3000 $ \ context -> do -- start blank canvas on port 3000
        send context $ do                 -- send this set of commands 
                moveTo(50,50)
                lineTo(200,100)
                lineWidth 10
                strokeStyle "red"
                stroke()                  -- this lays down the ink
````
