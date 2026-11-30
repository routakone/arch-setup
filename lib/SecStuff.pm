use strict;
use warnings;

package SecStuff;

# https://stackoverflow.com/questions/32719078/load-regex-from-file-and-match-groups-with-it-in-perl

sub read_patterns {
  my ( $filename ) = @_;
  open ( my $pattern_fh, '<:encoding(UTF-8)', $filename) or die "Could not open file '$filename': $!";
  chomp( my @patterns = <$pattern_fh> );
  # An empty alternative matches every line and would suppress everything.
  return grep { /\S/ } @patterns;
}

my @patterns = read_patterns('/etc/sec.d/suppress');

my $local_filename = '/etc/sec.d/suppress.local';
if (-e $local_filename) {
  push @patterns, read_patterns($local_filename);
}

# (?!) never matches
my $regex = @patterns ? join( '|', @patterns ) : '(?!)';
$regex = qr/$regex/;
#print "Using regex of: $regex\n";

sub my_match {
  my ( $line ) = @_;
  return $line =~ m/$regex/;
}

1;
