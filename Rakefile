task :test do
  require "puma"
  require "digest"
  spec = Gem.loaded_specs.fetch("puma")
  puts RUBY_DESCRIPTION, spec.full_gem_path, Digest::SHA256.file(File.expand_path("../../cache/#{spec.file_name}", spec.full_gem_path)).hexdigest
  ruby "-Ilib", "test/basic_test.rb", "--name", "/BasicUnixSocketTest#/", "--seed", "1234"
end
