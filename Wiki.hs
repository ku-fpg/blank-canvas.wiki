-- wiki generator support

module Wiki where
        
import Graphics.Blank
import Data.ByteString.Base64  -- Not sure why to use this, vs this *.URL version. This one works, though.
import qualified Data.ByteString as B
import Data.Char
import System.Exit
import qualified Control.Monad as M
import Text.Printf
import Data.Time.Clock
import Data.Time.Clock.POSIX
import System.Process

snapShot :: Context -> FilePath -> IO ()
snapShot context fileName = do
        txt <- send context $ do
                (width,height) <- size
                -- print a border, because we can (looks better in wiki)
                beginPath()
                moveTo(0,0)
                lineTo(width,0)
                lineTo(width,height)
                lineTo(0,height)
                closePath()
                lineWidth 1
                strokeStyle "black"
                stroke()
                -- read the whole canvas
                toDataURL()
        B.writeFile fileName $ decodeLenient $ B.pack $ fmap (fromIntegral . ord) $ tail $ dropWhile (/= ',') $ txt
        

wiki :: a -> a
wiki = id

close :: Context -> IO ()
close context = send context $ eval "open(location, '_self').close()"

quit :: IO a
quit = exitSuccess

whenM :: Monad m => Bool -> m () -> m ()
whenM = M.when

anim_png :: String -> IO String
anim_png nm = do
   n <- getPOSIXTime                
   return $ "tmp/" ++ nm ++ printf "_%013d" (floor (fromRational (toRational n) * 1000) :: Integer) ++ ".png"

build_anim :: String -> IO ()
build_anim nm = do
       callCommand $ "convert -delay 5 -loop 0 -dispose background tmp/" ++ nm ++ "_*.png images/" ++ nm ++ ".gif"
       return ()