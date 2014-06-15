This is our first example, a single red line.

[[images/Trivial.png]]

````{.Haskell .numberLines}
module Main where

import Graphics.Blank
import Wiki

main = blankCanvas 3000 $ \ context -> do

        send context $ do
                moveTo(50,50)
                lineTo(200,100)
                lineWidth 10
                strokeStyle "red"
                stroke()

        snapShot context "images/Trivial.png"

        
````
