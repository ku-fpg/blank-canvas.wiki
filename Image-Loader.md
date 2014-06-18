&laquo;[html5canvastutorials version](http://www.html5canvastutorials.com/tutorials/)&raquo;

[[images/Image_Loader.png]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank

main = blankCanvas 3000 $ \ context -> do
    send context $ do
        img1 <- newImage "/images/princess.jpg"
        img2 <- newImage "/images/fan.jpg"
        drawImage(img1,[69,50,97,129])
        drawImage(img2,[400,50])
````
