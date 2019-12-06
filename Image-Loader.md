
[[images/Image_Loader.png]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank

main :: IO ()
main = do
    blankCanvas 3000 $ \ context -> do
        url1 <- staticURL context "type/jpeg" "images/Haskell.jpg"
        url2 <- staticURL context "type/jpeg" "images/House.jpg"
        send context $ do
            img1 <- newImage url1
            img2 <- newImage url2
            drawImage(img1,[69,50,97,129])
            drawImage(img2,[200,50])
````
