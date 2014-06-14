-- wiki generator support

module Wiki where
        
import Graphics.Blank
import Data.ByteString.Base64  -- Not sure why to use this, vs this *.URL version. This one works, though.
import qualified Data.ByteString as B
import Data.Char

snapShot :: Context -> FilePath -> IO ()
snapShot context fileName = do
        -- read the whole canvas
        txt <- send context $ toDataURL()
        B.writeFile fileName $ decodeLenient $ B.pack $ fmap (fromIntegral . ord) $ tail $ dropWhile (/= ',') $ txt
        
