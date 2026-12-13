# Excon over a Unix socket

Unmodified lib, test, data and license from excon/excon at 1a102902e02a706454d44d08d8c23cbda7ed35d3. The focused Gemfile uses versions from [Excon CI](https://github.com/excon/excon/actions/runs/43777858666/job/133019270238), omitting developer tools. The replay uses Ruby 4.0.10 instead of 4.1 development.

Run `bundle exec rake test` for the two explicit connection tests and four HTTP status tests from BasicUnixSocketTest. The full 94-test class includes uploads that may fail during writes when Puma closes the connection. The six selected tests isolate the HTTP response and empty Host behavior.

[Producer](https://github.com/commitkin/demo-puma-excon) snapshots exclude .github. Main 41cbf4a8 is Puma 9875c1cd7d85b99f95d82c9381127a0103e698f7. Branch host 551719a9 applies a78e6176d11100cb1000734e283948baa2aa52bc (#3957). Control 1d3f05ae applies only the lib change from d09cb5967803614db64d6681e1d0cb52d2b797b9 (#4152) on top. All three gems declare 8.0.2. Compare the installed archive digests.
