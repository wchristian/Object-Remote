use strict;
use warnings;

use strictures 1;
use Test::More;
use Config;

plan tests => 2;

# Take Object::Remote out of PERL5LIB, where test harnesses put it, so that
# perl can only find it through -I.
local $ENV{PERL5LIB} = join $Config{path_sep},
  grep !-e "$_/Object/Remote.pm",
  split /\Q$Config{path_sep}\E/, $ENV{PERL5LIB} || '';

require Object::Remote::FatNode;
my $data =  do {
    no warnings 'once';
    $Object::Remote::FatNode::DATA;
};

ok $data !~ m|MODULELOADER_HOOK|mx,'MODULELOADER_HOOK should not be in the fatpack.';

$TODO = 'FatNode.pm quotes -I paths with single quotes, which do not work on Windows'
  if $^O eq 'MSWin32';
ok $data =~ m|^\$fatpacked\{"Object/Remote/Node\.pm"\}|m,
  'Modules that perl can only find through -I should be in the fatpack.';
undef $TODO;
