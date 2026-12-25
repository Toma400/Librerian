import std/tables

import librerian

let quoteShelfData = {
    "name"  : "Quotes",
    "descr" : "Librerian shelf used for storing quotes that affected us"
}.toTable()
var quoteShelf* = newShelf(quoteShelfData)
block TagRegistry:
    # createTag(quoteShelf, "Nietzsche")
    # createTag(quoteShelf, "Heidegger")
    # createTag(quoteShelf, "Obcowanie z ludźmi")
    # createTag(quoteShelf, "Duma")
    # createTag(quoteShelf, "Ludzkie, Arcyludzkie")
    discard
block Entries:
    discard
# addEntry(quoteShelf, "Hello", @["Nietzsche"])
# addEntry(quoteShelf, "Hi!!", @["Heidegger"])

# echo quoteShelf