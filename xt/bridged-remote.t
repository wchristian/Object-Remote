use strictures 1;
use Test::More;
plan skip_all => 'needs a perl of another platform in OBJECT_REMOTE_PERL_BIN'
  if $^O eq "MSWin32" and not $ENV{OBJECT_REMOTE_PERL_BIN};
use Test::Fatal;
use FindBin;

use lib "$FindBin::Bin/lib";

use TestClass;
use Object::Remote;

is exception {
  my $bridge = TestBridge->new::on('-');
  is $bridge->result, 23;
}, undef, 'no error during bridge access';

done_testing;
