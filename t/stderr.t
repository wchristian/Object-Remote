# Tests the stderr option of connections, which sends what the remote perl
# prints to its stderr to a handle of the caller.
use strictures 1;
use Test::More;
plan skip_all => 'needs a perl of another platform in OBJECT_REMOTE_PERL_BIN'
  if $^O eq "MSWin32" and not $ENV{OBJECT_REMOTE_PERL_BIN};

$ENV{OBJECT_REMOTE_TEST_LOGGER} = 1;

use Object::Remote;

my $captured = '';
open my $stderr, '>', \$captured or die "Could not open a handle: $!";

my $connection = Object::Remote->connect('-', stderr => $stderr);

my $message = "from the remote perl\n";
$connection->remote_sub('POSIX::write')->(2, $message, length $message);

# Look for the message at the start of a line, because the remote perl can
# print warnings of its own to stderr before it.
my $message_line = qr/^\Q$message\E/m;

# Make a few more calls, because the run loop only reads stderr while it
# waits for a call to return.
for (1 .. 20) {
  last if $captured =~ $message_line;
  $connection->remote_sub('POSIX::getpid')->();
}

like($captured, $message_line,
  'What the remote perl prints to stderr should arrive in the given handle.');

done_testing;
