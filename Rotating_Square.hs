module Main where

import Graphics.Blank
import Control.Concurrent
import Wiki -- (300,300)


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
        v <- wiki $ return $ floor (n*100)
        wiki $ whenM (floor(n * 100) `mod` 2 == 0) $ do
                file <- wiki $ anim_png "tmp/RS"
                wiki $ snapShot context $ file
                wiki $ whenM (v == 50) $ close context
        loop context (n + 0.01)

