# Implement the procedures for Freelancer Rates below.
#
# Practice working with Tcl numbers: braced `expr {...}` for integer and
# floating-point arithmetic, math functions (`ceil`, `floor`, `int`), and
# `incr` for updating integer counts in place.

# 1. dayRate hourlyRate
#    Return the daily rate for 8 billable hours as a floating-point number.
proc dayRate {hourlyRate} {
    set a 8.0
    return [expr {$a * $hourlyRate}]
    # multiply $hourlyRate by 8.0 inside a braced `expr`
}

# 2. applyDiscount beforeDiscount discount
#    Apply a percentage discount (e.g., 10 or 10.5) to `beforeDiscount` and
#    return the discounted floating-point price.
proc applyDiscount {beforeDiscount discount} {
    set a [expr {(100 - $discount)/100.0}]
    return [expr {$beforeDiscount * $a}]
    # compute the discounted price using floating-point arithmetic in `expr`
}

# 3. monthlyRate hourlyRate discount
#    Calculate the discounted rate for a 22-day month, rounded up to the
#    nearest whole integer.
proc monthlyRate {hourlyRate discount} {
    set a 22
    return [expr int(ceil([dayRate [applyDiscount $hourlyRate $discount]]*$a)) ] 
    # combine `dayRate`, `applyDiscount`, `ceil`, and `int`
}

# 4. daysInBudget budget hourlyRate discount
#    Calculate how many complete workdays fit within `budget` at the
#    discounted daily rate, rounded down to the nearest whole integer.
proc daysInBudget {budget hourlyRate discount} {
    return [expr int(floor($budget / [dayRate [applyDiscount $hourlyRate $discount]]))]
    # divide $budget by the discounted daily rate, then round down with `floor` and `int`
}

# 5. adjustBillableDays days delta
#    Adjust an integer `days` count by `delta` (positive or negative) using
#    `incr` and return the updated integer count.
proc adjustBillableDays {days delta} {
    return [incr days $delta]
    # update `days` in place with `incr`
}
