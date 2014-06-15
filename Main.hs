-- Shake Generator for wiki pages

import Development.Shake hiding (getDirectoryContents)
import Development.Shake.FilePath
import System.Process
import System.Directory (removeFile)
import qualified System.Directory as Dir
import System.Environment
import System.IO
import Data.List
import Control.Concurrent
import Data.Char

examples = ["Trivial.md"]

main :: IO ()
main = sequence_ [ update file | file <- examples ]

code_header = "````Haskell"

update :: String -> IO ()
update fileName = do
        h <- openFile fileName ReadMode
        let loop = do
       	     b <- hIsEOF h 
	     if b
	     then return []
	     else do
    	   	ln <- hGetLine h
		lns <- loop
		return (ln : lns)
        txts <- loop 
        hClose h
--       print txts

        let p = not . (code_header `isPrefixOf`)
        let textToKeep = takeWhile p txts

        txt <- readFile (replaceExtension fileName ".hs")


        let prog = reverse
                $ dropWhile (all isSpace)
                $ reverse
                [ ln 
                | ln <- lines txt 
                , not ("wiki $" `isInfixOf` ln)         -- remove the wiki stuff
                , not ("import Wiki" `isPrefixOf` ln)
                ]
                       
        let (h,w) = head $
              [ case words ln of
                 [_,_,_,n] -> read n
                 _ -> (384,512)
              | ln <- lines txt 
              , "import Wiki" `isPrefixOf` ln
              ] ++ [(384,512)]


--       print txt
        
        let new = unlines $
                       textToKeep ++
                       ["````Haskell"] ++
                       prog  ++
                       ["````"]



        if unlines (lines new) == unlines txts then putStrLn ("Not updating: " ++ fileName) else do
               h <- openFile fileName WriteMode
               hPutStr h new
               hClose h              
               putStrLn ("Updated: " ++ fileName) 

        -- Now, run the example
        putStrLn ("Rebuilding examples for: " ++ fileName)
        (_,_,_,ghc) <- createProcess (proc "ghc" ["-ignore-dot-ghci","-x","hs"
                                                ,"-e",":set prog \"Trivial.hs\""
                                                ,"-e",":main []"
                                                ,"Trivial.hs"
                                                ])
                                                

         -- wait a second, for things to start
        threadDelay (2 * 1000 * 1000)
 
        _browser <- createProcess (proc "/usr/bin/open" 
                               ["-a"
                               ,"/Applications/Google Chrome.app"
                               ,"http://localhost:3000/?height=" ++ show h ++ "&width=" ++ show w])
         -- wait 2 seconds, for things to start
        threadDelay (3 * 1000 * 1000)
        terminateProcess ghc

        putStrLn ("[Done]")

        -- open(location, '_self').close();