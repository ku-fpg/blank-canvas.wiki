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
