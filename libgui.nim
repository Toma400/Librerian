import shelf_quotes # used for examples
import librerian    # used for examples
import uing

const
  NAME = "Librerian"
  X_SIZE = 500
  Y_SIZE = 400
var SHELF : LibrerianShelf # used for examples

SHELF = quoteShelf

proc main = 
  let window = newWindow(NAME, X_SIZE, Y_SIZE)
  let label = newLabel($SHELF)

  window.child = label

  show window
  mainLoop()

init()
main()