&laquo;[html5canvastutorials version](http://www.html5canvastutorials.com/tutorials/)&raquo;

[[images/Radial_Gradient.png]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank
import qualified Graphics.Blank.Style as Style

main = blankCanvas 3000 $ \ context -> do
    send context $ do
        (width,height) <- size
        rect(0, 0, width, height)
        grd <- createRadialGradient (238, 50, 10, 238, 50, 300)
        -- light blue
        grd # addColorStop(0, "#8ED6FF")
        -- dark blue
        grd # addColorStop(1, "#004CB3")
        Style.fillStyle grd;
        fill();
````
