[[images/Line.png]]

(Example transliterated from <http://www.html5canvastutorials.com/tutorials/html5-canvas-lines/>)
````Haskell
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank                     -- import the blank canvas

main = blankCanvas 3000 $ \ context -> do -- start blank canvas on port 3000
    send context $ do                 -- send commands to this specific context
	moveTo(100,150)
	lineTo(450,50)
	stroke()
````
