[[images/Load_Image_Data_URL.png]]

Here is the [[The raw URL data | dataURL.txt]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import qualified Data.Text.IO as Text.IO
import           Graphics.Blank
import           Paths_wiki_suite
import           Wiki -- (578,200)

main :: IO ()
main = do
    dat <- getDataDir
    blankCanvas 3000 { root = dat } $ \ context -> do
        url <- Text.IO.readFile "data/dataURL.txt"
        send context $ do
               img <- newImage url
               drawImage (img,[0,0])
````
