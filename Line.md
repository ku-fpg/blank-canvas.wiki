Draw a single line. 

([Original in JavaScript](http://www.html5canvastutorials.com/tutorials/html5-canvas-lines/))

[[images/Line.png]]




#### Line.hs

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank

main = blankCanvas 3000 $ \ context -> do
    send context $ do
        moveTo(100,150)
        lineTo(450,50)
        stroke()
````

