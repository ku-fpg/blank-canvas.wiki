{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank                     -- import the blank canvas
import Wiki -- (500,200)

main = blankCanvas 3000 $ \ context -> do -- start blank canvas on port 3000
    send context $ do                 -- send commands to this specific context
	moveTo(100,150)
	lineTo(450,50)
	stroke()

    -- wiki $ txt <- send context $ toDataURL() ; print txt
    wiki $ snapShot context "images/Line.png"
    wiki $ close context
