#!/usr/bin/env perl

# Usage: ./get_mocking_text.pl --Text "Hello World!" [--Verbose]
# https://github.com/dwhiteplume/Mocking-Text-Generator

use strict;
use warnings;
use Getopt::Long;

# Enable verbose output
my $verbose = 0;
my $text = '';

GetOptions(
    'Text=s'   => \$text,
    'Verbose!' => \$verbose,
) or die "Usage: $0 --Text <string> [--Verbose]\n";

my @result;

foreach my $char (split //, $text) {
    if ($char =~ /[A-Za-z]/) {
        if (int(rand(2))) {
            push @result, uc($char);
            print "VERBOSE: true\n" if $verbose;
        } else {
            push @result, lc($char);
            print "VERBOSE: false\n" if $verbose;
        }
    } else {
        push @result, $char;
        print "VERBOSE: not letter\n" if $verbose;
    }
}

print join('', @result), "\n";
