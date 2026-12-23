set proj_dir [get_property DIRECTORY [current_project]]
set proj_name [get_property NAME [current_project]]
set out_dir "$proj_dir/overlay_out"
file mkdir $out_dir

set bit_file [lindex [glob -nocomplain "$proj_dir/$proj_name.runs/impl_1/*.bit"] 0]
set hwh_file [lindex [glob -nocomplain "$proj_dir/$proj_name.gen/sources_1/bd/*/hw_handoff/*.hwh"] 0]

file copy -force $bit_file "$out_dir/${proj_name}.bit"
file copy -force $hwh_file "$out_dir/${proj_name}.hwh"

puts "DONE: $out_dir/${proj_name}.bit and ${proj_name}.hwh"

