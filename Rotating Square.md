[[images/Rotating Square 0.png]]
[[images/Rotating Square 10.png]]
[[images/Rotating Square 20.png]]
[[images/Rotating Square 30.png]]
[[images/Rotating Square 40.png]]

````Haskell
module Main where

import Graphics.Blank
import Control.Concurrent


main = blankCanvas 3000 $ \ context -> do
     loop context (0 :: Float)

loop context n = do
        send context $ do
                (width,height) <- size
                clearRect (0,0,width,height)
                beginPath()
                save()
                translate (width / 2,height / 2)
                rotate (pi * n)
                beginPath()
                moveTo(-100,-100)
                lineTo(-100,100)
                lineTo(100,100)
                lineTo(100,-100)
                closePath()
                lineWidth 10
                strokeStyle "green"
                stroke()
                restore()
        threadDelay (20 * 1000)	
        loop context (n + 0.01)
````
