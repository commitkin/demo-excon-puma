task :test do
  require "puma"
  require "digest"
  spec = Gem.loaded_specs.fetch("puma")
  puts RUBY_DESCRIPTION, spec.full_gem_path, Digest::SHA256.file(File.expand_path("../../cache/#{spec.file_name}", spec.full_gem_path)).hexdigest
  ruby "-Ilib", "test/basic_test.rb", "--name", "/BasicUnixSocketTest#test_(connection_with_explicit_options_gets_a_response|sends_an_empty_host_header|get_returns_a_response_with_status_200)/", "--seed", "1234"
end
