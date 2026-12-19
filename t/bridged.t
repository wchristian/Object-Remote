use strictures 1;
use Test::More;
plan skip_all => 'needs a perl of another platform in OBJECT_REMOTE_PERL_BIN'
  if $^O eq "MSWin32" and not $ENV{OBJECT_REMOTE_PERL_BIN};
use Test::Fatal;
use FindBin;

use lib "$FindBin::Bin/lib";

$ENV{OBJECT_REMOTE_TEST_LOGGER} = 1;

use Object::Remote;

is exception {
  my $bridge = ORTestBridge->new::on('-'); #'localhost');
  is $bridge->call('counter'), 0;
  $bridge->call('increment');
  is $bridge->call('counter'), 1;
}, undef, 'no error during bridge access';

done_testing;
