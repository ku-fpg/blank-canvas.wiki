&laquo;[html5canvastutorials version](http://www.html5canvastutorials.com/tutorials/)&raquo;

[[images/Image_Size.png]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank

main = blankCanvas 3000 { static = ["images/Haskell.jpg"] } $ \ context -> do
    send context $ do
        img <- newImage "/images/Haskell.jpg"
        drawImage(img,[69,50,97,129])
````
