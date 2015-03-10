## For Maintainers

The wiki builder is also the testing framework.

From blank-canvas directory, first build the wiki-suite of tests

    % cd wiki-suite
    % make
    % cd ..

Now clone the wiki, in the blank-canvas directory.
  
    % git clone https://github.com/ku-fpg/blank-canvas.wiki.git
    % cd blank-canvas.wiki
    % make
    % ./dist/build/blank-canvas-wiki/blank-canvas-wiki

This generates the .md files.

If you want to manually run a test, use

    % ../wiki-suite/dist/build/wiki-suite/wiki-suite Draw_Image


