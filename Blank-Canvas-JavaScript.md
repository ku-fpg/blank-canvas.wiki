Blank Canvas can be used to generate JavaScript for use outside the direct interaction. We try share *generated* code idioms between the server/client model, and the stand alone model.

| Definition     | Meaning |
|----------------|---------|
| Client-side    | Code executing a JavaScript engine |
| Server-side    | Code executing on a Haskell process |
| Generator-side | Part of the code-generation phase |
| Offline        | Something done before a computation starts |

Generator-side can be Server-side, or Offline.

We generate:

    "function(bcObj) { .. } "

bcObj is a JavaScript object that contains the following values.

Arrays:

 * canvas[]  -- The are all the available contexts, contexts[0] is the default/start
 * images[]  --
 * gradients --
 * patterns --

Q: how do we allocate the specific elements? Client (dynamic) or Server (static)?

bcObj also contains the following methods

 * getImage(String url, Function k) { .. }

`k`, the last argument, is the continuation.

## Example Code

Most code is straight line. For example

    ...
    moveTo(100,200)
    ...

Translates to

    function(bc) { ...; bc.canvas[0].moveTo(100,200); ... }

The interesting things happen when the BlankCanvas API has a non-() return value.

There are two cases, client-side things, and generator/server-side things.

#### Client-specific answers

Consider `isPointInPath`

    boolean isPointInPath(float x, float y)

This is a computation that must be performed on the client, and reply that must be returned to the server.

#### Generator-specific answers



## Client/Sever Usage

## Stand Alone Usage





