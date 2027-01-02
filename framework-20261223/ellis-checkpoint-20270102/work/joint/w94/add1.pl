# puts the section on records into Answer.lean, before its end
BEGIN { local $/; open my $f, '<', 'record.txt' or die; $r = <$f> }
s/end Answer\n/$r/ or die 1;
$_ .= join '', map { "#print axioms Answer.$_\n" } qw(a_record_needs_three_sides needs_room any_number);
