import std/tables

import librerian

let tarotShelfData = {
    "name"  : "Tarot Decks",
    "descr" : "Librerian shelf used for storing tarot decks, owned or planned."
}.toTable()
let tarotNodes = {
    "comment" : LibrerianNode( # Node 1
        name:  "Comment",
        kind:  LString,
        value: ""
    ),
    "guide" : LibrerianNode( # Node 2 (should become seq[string] in the future)
        name:  "Guide",
        kind:  LString,
        value: ""
    ),
    "website" : LibrerianNode( # Node 3
        name:  "Website",
        kind:  LString,
        value: "",
    )
}.toTable()
var tarotShelf* = newShelf(tarotShelfData, tarotNodes)
block TagRegistry:
    createTag(tarotShelf, "owned")
    createTag(tarotShelf, "needed")     # for those we are certain to buy
    createTag(tarotShelf, "aesthetics") # little tarot/magic value, visuals dominate (= lesser priority/second-check if I *really* want it)
block Entries:
    addEntry(tarotShelf, "Waite's Deck",           @["owned"])
    addEntry(tarotShelf, "Thoth's Deck",           @["owned"])
    addEntry(tarotShelf, "Shadowscape's Deck",     @["owned"])
    addEntry(tarotShelf, "Tarot Oscuro",           @["needed"])
    addEntry(tarotShelf, "Phantasma Deck",         @["needed"])
    addEntry(tarotShelf, "Mushroom Hunter's Deck", @["aesthetics"])
    block Guides:
        editStringNode(tarotShelf, 1, "guide", "https://crowley-thoth.com/") # Thoth's
    block Websites:
        editStringNode(tarotShelf, 3, "website", "https://lapantherestudio.com/en-intl/products/tarot-oscuro")       # Oscuro
        editStringNode(tarotShelf, 4, "website", "https://www.tarot.com/tarot/decks/phantasma")                      # Phantasma
        editStringNode(tarotShelf, 5, "website", "https://fungiarcana.com/products/the-mushroom-hunters-tarot-deck") # Mushroom Hunter's
    block Comments:
        discard
    # addEntry(tarotShelf, "Azathoth's Deck", @[]):
    #     editStringNode("website", "https://www.internationaltarotfoundation.com/azathoth")