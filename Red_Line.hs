module Main where

import Graphics.Blank
import Wiki -- (384,512)

main = blankCanvas 3000 $ \ context -> do
        send context $ do
                moveTo(50,50)
                lineTo(200,100)
                lineWidth 10
                strokeStyle "red"
                stroke()

        wiki $ snapShot context "images/Red_Line.png"
        wiki $ close context