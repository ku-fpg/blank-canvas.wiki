
[[images/Draw_Image.png]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank

main :: IO ()
main = do
    blankCanvas 3000 $ \ context -> do
        send context $ do
            img <- newImage "images/Haskell.jpg"
            drawImage(img,[69,50])
````
