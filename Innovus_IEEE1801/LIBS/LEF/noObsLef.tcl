set file1 [open gsclib045_macro.lef r]
set file2 [open gsclib045_macro_update.lef w]
set flag 0
while {[gets $file1 line] >= 0} {
  if {[regexp {OBS} $line]} {
     set flag 1
     puts $file2 $line
  } elseif {[regexp {END} $line]} { 
     if {$flag == 1} {
        set flag 0
     }
     puts $file2 $line
  } elseif {[regexp {POLYGON} $line]} {
      set tmpline $line
      if {$flag == 1} {
         set tmpline "\#      $line"
      }
      puts $file2 $tmpline
  } elseif {[regexp {RECT} $line]} {
      set tmpline $line
      if {$flag == 1} {
         set tmpline "\#      $line"
      }
      puts $file2 $tmpline
  } else {
      puts $file2 $line
  } 
}
close $file1
close $file2
