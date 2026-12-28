import std/tables

import librerian

let quoteShelfData = {
    "name"  : "Quotes",
    "descr" : "Librerian shelf used for storing quotes that affected us"
}.toTable()
let quoteNodes = {
    "author" : LibrerianNode( # Node 1
        name:  "Author",
        kind:  LString,
        value: "",
    )
}.toTable()
var quoteShelf* = newShelf(quoteShelfData, quoteNodes)
block TagRegistry:
    # createTag(quoteShelf, "Nietzsche")
    # createTag(quoteShelf, "Heidegger")
    # createTag(quoteShelf, "Obcowanie z ludźmi")
    # createTag(quoteShelf, "Duma")
    # createTag(quoteShelf, "Ludzkie, Arcyludzkie")
    discard
block Entries:
    addEntry(quoteShelf, "Heyo!", @[])
    editStringNode(getShelfEntry(quoteShelf, 0), "author", "Toma400")
    discard
# addEntry(quoteShelf, "Hello", @["Nietzsche"])
# addEntry(quoteShelf, "Hi!!", @["Heidegger"])

# echo quoteShelf