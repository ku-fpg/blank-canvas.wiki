Draw a single line. &laquo;[html5canvastutorials version](http://www.html5canvastutorials.com/tutorials/html5-canvas-lines/)&raquo;

[[images/Line.png]]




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

