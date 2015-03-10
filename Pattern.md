
[[images/Pattern.png]]

````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import           Graphics.Blank
import qualified Graphics.Blank.Style as Style

main :: IO ()
main = blankCanvas 3000 $ \ context -> do
    send context $ do
        imageObj <- newImage "/images/Haskell.jpg"
        pattern <- createPattern (imageObj,"repeat")
        rect(0, 0, width context, height context);
        Style.fillStyle pattern;
        fill();
````
