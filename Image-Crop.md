&laquo;[html5canvastutorials version](http://www.html5canvastutorials.com/tutorials/)&raquo;

[[images/Image_Crop.png]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank

main = blankCanvas 3000 { static = ["images/Haskell.jpg"], debug = True } $ \ context -> do
    send context $ do
        img <- newImage "/images/Haskell.jpg"
        drawImage(img,[150,0,150,150,50,50,150,200])
````
