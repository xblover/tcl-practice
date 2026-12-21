# Implement the procedures for Language List below.
#
# Practice working with Tcl lists: creating lists (`list`), appending
# (`lappend`), filtering (`lsearch`), indexing and slicing (`lindex`, `lrange`),
# inserting and replacing (`linsert`, `lset`), counting and ordering (`llength`,
# `lsort`, `lreverse`), and destructuring (`lassign`).

# 1. newList
#    Return an empty list of languages.
proc newList {} {
    set a [list ]
    return  $a
    # return an empty list
}

# 2. addLanguage languages lang
#    Append lang to languages and return the updated list.
proc addLanguage {languages lang} {
    lappend languages $lang
    return $languages
    # append lang to the local variable languages and return it
}

# 3. removeLanguage languages lang
#    Return a list with all exact occurrences of lang removed.
proc removeLanguage {languages lang} {
    set langs [lsearch -all -inline -not -exact $languages $lang]
    return $langs
    # filter out elements matching lang exactly using lsearch
}

# 4. firstLanguage languages
#    Return the first language in languages (or "" if empty).
proc firstLanguage {languages} {
    return [lindex $languages 0]
    # index element 0
}

#    lastLanguage languages
#    Return the last language in languages (or "" if empty).
proc lastLanguage {languages} {
    return [lindex $languages end]
    # index the last element using end
}

#    sliceLanguages languages first last
#    Return the sublist from first through last, inclusive.
proc sliceLanguages {languages first last} {
    return [lrange $languages $first $last]
    # extract the range from first to last
}

# 5. insertLanguage languages index lang
#    Insert lang before index and return the new list.
proc insertLanguage {languages index lang} {
    set langs [linsert $languages $index $lang]
    return $langs
    # insert lang at index
}

#    replaceLanguage languages index lang
#    Replace the element at index with lang and return the updated list.
proc replaceLanguage {languages index lang} {
    set langs [lreplace $languages $index $index $lang]
    return $langs
    
    # update the element at index in languages
}

# 6. countLanguages languages
#    Return the number of languages in the list.
proc countLanguages {languages} {
    return [llength $languages]
    # return the length of languages
}

#    sortLanguages languages
#    Return a new list sorted alphabetically.
proc sortLanguages {languages} {
    return [lsort $languages]
    # sort languages
}

#    reverseLanguages languages
#    Return a new list with the languages in reverse order.
proc reverseLanguages {languages} {
    return [lreverse $languages]
    # reverse languages
}

# 7. splitFirstLanguage languages
#    Return a two-element list containing the first language and a list of the
#    remaining languages.
proc splitFirstLanguage {languages} {
    set first ""
    set a [lassign $languages first ]
    set langs [list $first $a]
    return $langs
    # unpack the first element with lassign, then return a list of first and rest
}
