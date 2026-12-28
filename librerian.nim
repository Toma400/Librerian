import std/strformat
import std/strutils
import std/sequtils
import std/tables

type
  LibrerianNodeType* = enum
    LString
  LibrerianNode* = object
    name* : string
    case kind*: LibrerianNodeType
    of LString:
      value*: string
  LibrerianTag* = ref object
    name  : string
  LibrerianEntry* = ref object
    name  : string
    tags  : seq[LibrerianTag]
    # Nodes (would likely need to be taken from Shelf's Referrer instead of added, so that it can
    # only be edited, ensuring Entry has the same structure despite using ambivalent seq[Node])
    # (could also be Table potentially to ensure easier comparisons?)
    nodes : Table[string, LibrerianNode]
  LibrerianShelf* = ref object
    name*   : string
    descr   : string
    tags    : seq[LibrerianTag]
    entries : seq[LibrerianEntry]
    # NodeReferrer? creating individual Entry's `nodes` seq and...
    # SearchableNodes - seq of Node keys to check against
    # Node being rather simple (e.g. NodeString being just `str` type) would
    # have easy comparisons likely being `Node == Node`, maybe they could
    # have more complex comparisons with more complex nodes? but otherwise should
    # be minimally computationally requiring
    node_ref : Table[string, LibrerianNode] # copied during entry creation
proc `$`* (le: LibrerianEntry): string =
    var nodes : string
    for _, n in le.nodes:
      case n.kind:
        of LString: nodes &= &"\n ^ {n.name} : {n.value}"
    return fmt"{le.name} | {map(le.tags, proc(t: LibrerianTag): string = t.name)}{nodes}"
proc `$`* (ls: LibrerianShelf): string = 
    var entries : string
    for e in ls.entries: entries &= &"\n{e}"
    return fmt"""SHELF | {ls.name}: {ls.descr}
    === DATA ==========
    Tags: {map(ls.tags, proc(t: LibrerianTag): string = t.name)}
    === ENTRIES =======
    Count: {len(ls.entries)}{entries}
    """.unindent()

proc newShelf* (data_table: Table[string, string], node_ref: Table[string, LibrerianNode]): LibrerianShelf =
    # here could be something checking for keys and yielding copy/editing `data_table`
    # with items that would be later used? e.g. defining req fields (name?) and defaulting
    # for optional ones (e.g. descr)
    # todo: _node_ref_ setup!!
    new(result)
    result.name     = data_table["name"]
    result.descr    = data_table["descr"]
    result.node_ref = node_ref
proc createTag* (ls: LibrerianShelf, tag_name: string) =
    add(ls.tags, LibrerianTag(
      name: tag_name
    ))
proc addEntry* (ls: LibrerianShelf, e_name: string, tags: seq[string]) =
    var tag_checked : seq[LibrerianTag]
    for t in tags: # this system ensures str is in w/o erroring if not
      for tc in ls.tags: # ^ eventually would use LibrerianTag so it's equal check
        if t == tc.name: add(tag_checked, tc)
          
    add(ls.entries, LibrerianEntry(
      name:  e_name,
      tags:  tag_checked,
      nodes: ls.node_ref
    ))
    
# template `addEntry`* (ls: LibrerianShelf, e_name: string, tags: seq[string], process: untyped) =
#     # == SUGAR SYNTAX ==
#     # addEntry(...):
#     #   editNode()
#     #   editNode()
#     addEntry(ls, e_name, tags)
#     ls.entries[len(ls.entries) - 1].process
    
proc editStringNode* (le: LibrerianEntry, key: string, edit_value: string) =
    if le.nodes[key].kind == LString:
      le.nodes[key].value = edit_value
    else: raise newException(Exception, "Tried to edit non-LString node with LString node procedure! Node attempted: " & key)

proc editStringNode* (ls: LibrerianShelf, nb: int, key: string, edit_value: string) =
    if len(ls.entries) > nb:
      editStringNode(ls.entries[nb], key, edit_value)
    else: raise newException(Exception, "Tried to edit node out of bound.")

# proc editNode[T: LibrerianNodeType]* (le: LibrerianEntry, key: string, edit_value: LibrerianNodeType) = # LibrerianValue? this one being unwrappeable?
#     case type(edit_value):
#     of LString: le.nodes[key].value = edit_value
#     discard

# addEntry(quoteShelf, """
#   O przyjaciołach. – Rozważ to tylko kiedyś sam z sobą, jak różne są uczucia, jak podzielone zdania, nawet między najbliższymi znajomymi; jak nawet te same zdania w głowach twych przyjaciół zajmują zupełnie inne miejsce lub posiadają zupełnie inną siłę niż w twojej; jak stokrotne zjawiają się powody do nieporozumienia, do wrogiego rozstania się. Po tym wszystkim powiesz do siebie: jak niepewnym jest grunt, na którym opierają się wszystkie nasze związki i przyjaźnie, jakże bliskie są chłodne ulewy lub złe pogody, jak osamotniony jest każdy człowiek! Jeśli kto wniknie w to, a oprócz tego w to także, że wszystkie zdania jego bliźnich, ich rodzaj i siła, równie są konieczne i nieodpowiedzialne jak ich postępki, posiądzie oko na tę wewnętrzną konieczność zdań, wypływającą z nierozwiązalnego splotu charakteru, zajęć, talentu, otoczenia – a tak wyzbędzie się może goryczy i ostrości uczucia, z jaką ów mędrzec zawołał: "Przyjaciele, nie ma wcale przyjaciół!". Powie raczej sobie: tak, są przyjaciele, ale błąd, złudzenie co do ciebie przyprowadziły ich ku tobie; prawie zawsze bowiem takie stosunki ludzkie opierają się na tym, że to lub owo nigdy nie zostanie wypowiedziane, a nawet, że nigdy o te rzeczy nie potrącą: lecz niechaj się potoczą te kamyczki, stacza się za nimi przyjaźń i pęka. Czyż są ludzie, którzy by nie byli śmiertelnie obrażeni, gdyby się dowiedzieli, co w gruncie rzeczy wiedzą o nich ich najbardziej zaufani przyjaciele? – Poznając siebie samych i patrząc na samą swą istotę jako na zmienną sferę mniemań i nastrojów, i tym samym ucząc się gardzić nią nieco, przywracamy z powrotem równowagę między sobą i innymi. Prawda to, że mamy słuszne przyczyny, każdego ze swych znajomych, choćby to byli ludzie najwięksi, mało szanować; ale równie słuszne, to uczucie zwrócić przeciw sobie samym. – Dlatego znosimy się wzajemnie, ponieważ znosimy samych siebie; a może dla każdego wybije kiedyś radośniejsza godzina, w której rzeknie:
#   
#   "Przyjaciele, nie ma przyjaciół wcale!" – zawołał mędrzec, umierając.
#   "Wrogowie, nie ma wroga wcale!" – wołam ja, szaleniec żywy.
# """.unindent(),
# @["Nietzsche", "Obcowanie z ludźmi", "Ludzkie, Arcyludzkie"])
# addEntry(quoteShelf, """
#   Zarozumiałość. – Przed niczym nie należy się tak strzec jak przed plenieniem się tego zielska, które nazywa się zarozumiałością i psuje nam najlepsze żniwa; gdyż bywa zarozumiałość w serdeczności, w okazywaniu szacunku, w życzliwej poufałości, w pieszczocie, w radzie przyjacielskiej, w wyznawaniu błędów, w litości dla innych, a wszystkie te piękne rzeczy wzbudzają wstręt, jeśli wśród nich rośnie owo zielsko. Człowiek pełen zarozumiałości, to znaczy taki, który chce mieć większe znaczenie niż ma lub jakie mu przypisują, zawsze błędnie kalkuluje. Wprawdzie zdobywa sobie chwilowo powodzenie, w tym znaczeniu, że ludzie, względem których okazuje swą zarozumiałość, zwykle spłacają mu miarę czci, jakiej żąda, z bojaźni lub dla świętego spokoju; lecz za to mszczą się złośliwie, odejmując od wartości, którą mu nadawali dotychczas, akurat tyle, o ile jej żądał za dużo. Nie ma nic, co by ludzie kazali sobie odpłacać drożej nad upokorzenie. Człowiek zarozumiały swą prawdziwą, wielką zasługę może uczynić w oczach innych tak podejrzaną i nędzną, że ci następują na nią zabłoconymi nogami. – Nawet na dumną postawę należy sobie tylko tam pozwalać, gdzie się jest zupełnie pewnym, że się nie będzie źle zrozumianym i uważanym za człowieka zarozumiałego, na przykład wobec przyjaciół lub małżonek. Nie ma bowiem większej głupoty w obcowaniu z ludźmi niż zyskać sobie opinię człowieka pełnego zarozumiałości; jest to jeszcze gorzej niż nie nauczyć się grzecznie kłamać. 
# """.unindent(),
# @["Nietzsche", "Duma", "Ludzkie, Arcyludzkie"])