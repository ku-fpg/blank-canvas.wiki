[[images/Load_Image_Data_URL_3.png]]

In 0.5.* and above, we can create the data URL directly from the contents.
Here we also load using liftIO to read the contents from inside the `Canvas`
monad.

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank
import qualified Data.Text as Text
import qualified Data.Text.IO as Text.IO
import Control.Monad.IO.Class

main = blankCanvas 3000 $ \ context -> do
    send context $ do
           url <- liftIO $ readDataURL "image/jpeg" "images/Haskell.jpg"
           img <- newImage url
           drawImage (img,[0,0])
````
