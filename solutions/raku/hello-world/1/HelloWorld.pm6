unit module HelloWorld:ver<1>;

sub hello ($name?) is export {
  my $subject = $name || "World";
  "Hello, $subject!"
}