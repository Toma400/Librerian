import shelf_quotes # used for examples
import librerian    # used for examples
import uing

const
  NAME = "Librerian"
  X_SIZE = 500
  Y_SIZE = 400
var SHELVES : seq[LibrerianShelf] # available shelves
var SHELF   : LibrerianShelf      # shelf used; used for examples

add(SHELVES, quoteShelf)
SHELF = SHELVES[0]

proc main = 
  let window = newWindow(NAME, X_SIZE, Y_SIZE)
  let label = newLabel($SHELF)

  # let shelves_box = newVerticalBox(true)
  # window.child    = shelves_box
  # var mh: TableModelHandler
  # var tp: TableParams
  # tp.model = newTableModel(addr mh).impl
  # let shelves_list  = newTable(addr tp)
  # shelves_box.add shelves_list, true
  
  window.child = label

  show window
  mainLoop()

init()
main()