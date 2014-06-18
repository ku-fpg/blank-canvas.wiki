&laquo;[html5canvastutorials version](http://www.html5canvastutorials.com/tutorials/)&raquo;

[[images/Pattern.png]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank

main = blankCanvas 3000 $ \ context -> do
    send context $ do
        (width,height) <- size
        imageObj <- newImage "/images/fan.jpg"
        pattern <- createPattern (imageObj,"repeat")
        rect(0, 0, width, height);
        Style.fillStyle pattern;
        fill();
````
