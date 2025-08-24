
proc indent {str amount} {
	return [string repeat "\t" $amount]$str
}

proc style {format} {
	set output "";
	foreach c [split $format ""] {
		set index [string first $c "krgybmcw"];
		if {[expr $index > -1]} {
			append output "\033\[[expr 30 + $index]m"
			continue
		}
		
		set index [string first $c "KRGYBMCW"];
		if {[expr $index > -1]} {
			append output "\033\[[expr 40 + $index]m"
			continue
		}

		set index [string first [string tolower $c] "losu~"];
		if {[expr $index > -1]} {
			append output "\033\[[lindex {1 3 9 4 0} $index]m"
			continue	
		}
	}

	return $output
}
