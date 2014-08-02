[[images/Load_Image_Data_URL_2.png]]

In 0.5.* and above, we can create the data URL directly from the contents.

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank
import qualified Data.Text as Text
import qualified Data.Text.IO as Text.IO


main = blankCanvas 3000 $ \ context -> do
    url <- readDataURL "image/jpeg" "images/Haskell.jpg"
    send context $ do
           img <- newImage url
           drawImage (img,[0,0])
````
