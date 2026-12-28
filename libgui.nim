import shelf_tarot_decks # used for examples
import shelf_quotes      # used for examples
import librerian         # used for examples
import uing

const
  NAME = "Librerian"
  X_SIZE = 500
  Y_SIZE = 400
var SHELVES : seq[LibrerianShelf] # available shelves
# var SHELF   : LibrerianShelf      # shelf used; used for examples

add(SHELVES, tarotShelf)
add(SHELVES, quoteShelf)
# SHELF = SHELVES[0]

# > Entry   - str
# > Spinbox - int

var window         : Window   # app's window
var mbox           : Box      # main box
var moduleSelector : Combobox
var label          : Label    # TEMPORARY!!

# # GUI items
# # let mbox   = newVerticalBox(true) # main box
# # let label  = newLabel($SHELF)
# 
# # var test : Entry
# 
proc updateLabel (sender: Combobox) =
    if moduleSelector.selected != -1:
      label.text = $SHELVES[moduleSelector.selected]

proc main =
    window         = newWindow(NAME, X_SIZE, Y_SIZE)
    mbox           = newVerticalBox(true)
    moduleSelector = newCombobox(onselected=updateLabel)
    label          = newLabel()
    for sh in SHELVES:
      add(moduleSelector, sh.name)
      
    # var test  = newEntry()
    # test.text = "!!!"
    add(mbox, moduleSelector)
    add(mbox, label)
    window.child = mbox

# 
#   # let shelves_box = newVerticalBox(true)
#   # window.child    = shelves_box
#   # var mh: TableModelHandler
#   # var tp: TableParams
#   # tp.model = newTableModel(addr mh).impl
#   # let shelves_list  = newTable(addr tp)
#   # shelves_box.add shelves_list, true
#   # add(mbox, test)
#   # add(mbox, label)
#   
#   # window.child = label
# 
    show window
    mainLoop()

init()
main()