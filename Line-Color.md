&laquo;[html5canvastutorials version](http://www.html5canvastutorials.com/tutorials/)&raquo;

[[images/Line_Color.png]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank

main = blankCanvas 3000 $ \ context -> do
    send context $ do
        moveTo(100,150)
        lineTo(450,50)
        lineWidth 5
        strokeStyle "#ff0000"
        stroke()
````
