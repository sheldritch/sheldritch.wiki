#!/usr/bin/env perl

use feature qw(say);
use feature qw(declared_refs);
use strict;
use warnings;

my $matchFound;
my $topLevel = "";

my @files = `find */ -name '*.md'`;

foreach my $line (@files) {
	chomp($line);
	my $path = $line =~ s/\.md$//r;
	if ($line =~ /(.*?)\/(.*\/)*(.*?)\.md/) {
		$matchFound = 1;

		if ($1 ne $topLevel) {
			# close last top level
			say "====\n" if ($topLevel);
			$topLevel = $1;
			say ".$topLevel";
			say "[%collapsible]\n====";
		}
		say "* xref:$3\[$3]";
		say "* link:$3\[$3]";
		say "* xref:$path\[$3]";
		say "* link:$path\[$3]";
		say "* link:$3.md[$3]";
		say "* xref:$3.md[$3]";
	} else {
		warn "UNMATCHED -- $line";
	}
}
say "====\n" if ($topLevel);
