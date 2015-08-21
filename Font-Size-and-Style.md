
[[images/Font_Size_and_Style.png]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank

main :: IO ()
main = blankCanvas 3000 $ \ context -> do
    send context $ do
        font "40pt Calibri"
        fillText("Hello World!", 150, 100)
````
