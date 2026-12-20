# Implement the procedures for Scratchpad below.
#
# Practice working with Tcl variables as untyped bindings: passing variable
# names (`var`) vs. values (`$var`), using 1-argument `set` for indirect
# lookups, modifying variables in place with `append`, removing variables
# with `unset`, and creating read-only bindings with `const`.

# 1. formatLabel text
#    Define a constant `tag` with value "NOTE" using `const`, and return
#    "\[<tag>\] <text>".

proc formatLabel {text} {
    const NOTE_TAG "NOTE"
    return "\[$NOTE_TAG\] $text"
    # bind `tag` using `const`, then format and return the labeled text
}

# 2. buildLine prefix first second
#    Concatenate <prefix>, ": ", <first>, ", ", and <second> into a variable
#    using `append`, and return the updated string.
proc buildLine {prefix first second} {
    # set a ""
    # append a $prefix ": " $first ", " $second
    # return $a
    append prefix ": " $first ", " $second
    return $prefix
    # use `append` with the variable name (not $line) to build the line
}

# 3. lookupPreset name
#    Define constants `preset_short` ("1 line"), `preset_medium` ("5 lines"),
#    and `preset_long` ("20 lines"), and return the matching preset using
#    1-argument `set`.
proc lookupPreset {name} {
    const preset_short "1 line"
    const preset_medium "5 lines"
    const preset_long "20 lines"
    set a preset_${name}
    # set varName 返回变量当前的值，还能让你查找名字保存在另一个变量里的变量
    return [set $a]
    
    # bind the three preset constants, then use 1-arg `set` to look up "preset_$name"
}

# 4. clearScratch label
#    Bind a temporary variable `scratch` to <label>, delete it with `unset`,
#    then safely clear `scratch` and an uninitialized variable `stale_cache`
#    using `unset -nocomplain`, and return "cleared: <label>".
proc clearScratch {label} {
    set scratch $label
    unset scratch
    unset -nocomplain scratch stale_cache
    return "cleared: $label"
    # set scratch, unset it, call `unset -nocomplain`, and return the summary
}
