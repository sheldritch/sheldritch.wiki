#!/usr/bin/env perl

use feature qw(say);
use feature qw(declared_refs);
use strict;
use warnings;

my $matchFound;
my $topLevel = "";

my @files = `find */ -name '*.md'`;

foreach my $line (@files) {
	if ($line =~ /(.*?)\/(.*\/)*(.*?)\.md/) {
		$matchFound = 1;
		chomp($line);

		if ($1 ne $topLevel) {
			# close last top level
			say "====\n" if ($topLevel);
			$topLevel = $1;
			say ".$topLevel";
			say "[%collapsible]\n====";
		}
		#say "* link:$line\[$3]";
		say "* [[$3]]";
	} else {
		warn "UNMATCHED -- $line";
	}
}
say "====\n" if ($topLevel);
