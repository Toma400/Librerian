# type
#   LibrerianNode = object
#   LibrerianTag = ref object
#     colour : tuple[r,g,b: uint8]
#   LibrerianEntry = ref object
#     nodes : Table[string, LibrerianNode]
#     tags  : seq[string, LibrerianTag]
#   LibrerianShelf = object
#     entries : seq[LibrerianEntry]
#     tags    : seq[string, LibrerianTag]
# 
# # quote entry, so simplest one (only one string Node being quote itself?)
# proc newQuote* (): LibrerianEntry =
#     discard
# 
type
  LibrerianNodeType* = enum
    LString
  LibrerianNode* = object
    case kind*: LibrerianNodeType
      of LString:
        discard

zakupki