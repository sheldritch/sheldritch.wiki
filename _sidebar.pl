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
		my $title = $3 =~ s/:/\\:/gr;
		say "* xref:$title\[$title]";
		say "* link:$title\[$title]";
		say "* xref:$path\[$title]";
		say "* link:$path\[$title]";
		say "* link:$title.md[$title]";
		say "* xref:$title.md[$title]";
	} else {
		warn "UNMATCHED -- $line";
	}
}
say "====\n" if ($topLevel);
