#!/usr/bin/perl
use strict;
use warnings;

# configuratie
my $border="40";
my $density="300";
my $pointsize="72";
my $annotate_offset="+100+100";
my $undercolor="rgba(0,0,0,0.2)";
my $strokewidth="3";
my $debug=1;
my $file='randjes.csv';
sub trims($);
open(my $fh, '<', $file) or die "Could not open file '$file' $!";

while(my $line = <$fh>) {
    chomp $line;
    $line =~ s/^\s+|\s+$//g; # Remove leading and trailing whitespace
    if ($line eq '') {
        next; # Skip empty lines
    }
    # my @fields=split(/,/, $line);
    my ($infile,$outfile,$beschrijving)=trims($line);
    if (-e $outfile){
        print "Outfile: '$outfile' already exists. Skipping.\n" if $debug;
        next;
    }
    if (-e $infile){
        print "Infile: '$infile', Outfile: '$outfile', Beschrijving: '$beschrijving'\n";
        my $cmd = qq{magick $infile -density $density -border $border -bordercolor white }
            .qq{-gravity southwest -stroke white -strokewidth $strokewidth -fill black -undercolor "$undercolor" }
            .qq{-pointsize $pointsize -annotate $annotate_offset "$beschrijving" $outfile};
        print $cmd . "\n" if $debug; # Print the command for debugging
        system($cmd) == 0 or warn "Failed to execute command: $cmd\n";
    }
}

# declaration of the trims function
sub trims($) {
    my $string = shift;
    my @fields= split/,/,$string;
    for my $i (0 .. $#fields) {
        $fields[$i] =~ s/^\s+|\s+$//g;
        $fields[$i] =~ s/^"|"$//g;
    }
    return @fields;
}
