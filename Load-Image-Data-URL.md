[[images/Load_Image_Data_URL.png]]

Here is the [[The raw URL data | dataURL.txt]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import qualified Data.Text.IO as Text.IO
import           Graphics.Blank

main :: IO ()
main = do
    blankCanvas 3000 $ \ context -> do
        url <- Text.IO.readFile "data/dataURL.txt"
        send context $ do
               img <- newImage (URL url)
               drawImage (img,[0,0])
````
