-- Shake Generator for wiki pages

import Development.Shake hiding (getDirectoryContents)
import Development.Shake.FilePath
import System.Process
import System.Directory (removeFile)
import qualified System.Directory as Dir
import System.Environment
import System.IO
import Data.List

examples = ["Trivial.md"]

main :: IO ()
main = sequence_ [ update file | file <- examples ]

code_header = "## Code"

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
       let textToKeep = takeWhile (not . (code_header `isPrefixOf`)) $ txts
--       print textToKeep
       
       txt <- readFile (replaceExtension fileName ".hs")
--       print txt
       
       h <- openFile fileName WriteMode
       hPutStr h $ unlines $
               textToKeep ++
               [code_header] ++
               [""] ++
               [ "    " ++ xs | xs <- lines txt ]
       hClose h              

--       h <- openFile fileName ReadMode

{-
--(replaceExtension fileName ".md")

main2 ("clean":_) = do
      sequence_ [ do b <- Dir.doesFileExist nm
      		     if b 
		     then removeFile nm 
		     else return ()
 		| nm <- generated_markdown 
		]
-}
main2 _ = error "bad argument: expecting build or clean"
