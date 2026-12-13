#!/bin/bash
set -euo pipefail
archive=$(realpath "$1")
dir=$(mktemp -d)
gem install --install-dir "$dir" --local --no-document --ignore-dependencies "$archive"
source_dir="$dir/gems/puma-8.0.2"
cmp "$archive" "$dir/cache/puma-8.0.2.gem"
sha256sum "$archive"
gem specification --ruby "$archive" > "$source_dir/puma.gemspec"
export BUNDLE_GEMFILE="$PWD/Fixed"
sed "s|^gem \"puma\"$|gem \"puma\", path: \"$source_dir\"|" Gemfile > Fixed
cp Gemfile.lock Fixed.lock
bundle install --local
bundle list
bundle exec rake test
