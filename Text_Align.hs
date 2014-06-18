{-# LANGUAGE OverloadedStrings #-}
module Main where

import Graphics.Blank
import Wiki -- (578,200)

main = blankCanvas 3000 $ \ context -> do
    send context $ do
        (width,height) <- size
        let x = width / 2
        let y = height / 2
        font "30pt Calibri"
        textAlign "center"
        fillStyle "blue"
        fillText("Hello World!", x, y)


    wiki $ snapShot context "images/Text_Align.png"
    wiki $ close context
