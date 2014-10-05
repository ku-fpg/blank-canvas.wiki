Blank Canvas can be used to generate JavaScript for use outside the direct interaction.

We generate:

    "function(bcObj) { .. } "

bcObj is a JavaScript object that contains the following values.

 * contexts[]  -- The are all the available contexts, contexts[0] is the default/start

bcObj also contains the following methods

 * getImage(String url, Function k) { .. }

`k`, the last argument, is the continuation.





