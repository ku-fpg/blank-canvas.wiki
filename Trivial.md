## Canvas

[[images/Trivial.png]]

## Commentary

This is our first example, a single line.

## Code

    module Main where
    
    import Graphics.Blank
    import Wiki
    
    main = blankCanvas 3000 $ \ context -> do
    
            send context $ do
                    moveTo(50,50)
                    lineTo(200,100)
                    lineWidth 10
                    strokeStyle "red"
                    stroke()
    
            snapShot context "images/Trivial.png"
    
            
