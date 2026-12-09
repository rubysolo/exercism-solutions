use 5.006;
use strict;
use warnings;

package Bob;

our $VERSION = '1.000';

use Exporter 5.57 qw(import);

our @EXPORT_OK = qw(hey);

sub hey {
  my $heard = shift(@_);
  $heard =~ s/^\s*(.*?)\s*$/$1/;

  if (silence($heard)) {
    "Fine. Be that way!"
  } elsif (shouting($heard)) {
    "Whoa, chill out!"
  } elsif (question($heard)) {
    "Sure."
  } else {
    "Whatever."
  }
}

sub silence {
  my $heard = shift(@_);
  $heard =~ /^$/;
}

sub shouting {
  my $heard = shift(@_);

  my $upper = $heard;
  $upper =~ s/[a-z]/[A-Z]/;

  $heard eq $upper && $heard =~ /[A-Z]/;
}

sub question {
  my $heard = shift(@_);
  $heard =~ /\?$/;
}

1;