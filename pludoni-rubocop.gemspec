# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "pludoni-rubocop"
  spec.version = "1.69.0"
  spec.authors = ["Stefan Wienert"]
  spec.email = ["info@stefanwienert.de"]

  spec.summary = "Shared company Rubocop"
  spec.description = "Shared company Rubocop"
  spec.homepage = "https://github.com/pludoni/pludoni-rubocop"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0.0"

  spec.metadata["homepage_uri"] = spec.homepage

  # Dir statt git ls-files: als path-Gem im Monorepo-Docker-Build (developers/bund) gibt es kein .git
  spec.files = Dir.chdir(__dir__) { Dir['*.yml', '{lib,exe}/**/*', 'README.md', 'LICENSE.txt'] }
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # betterlint requires 1.62
  # spec.add_dependency "betterlint", "~> 1.13.0"
  spec.add_dependency 'rubocop', '~> 1.69.2'
  spec.add_dependency 'rubocop-rails', '~> 2.28.0'
  spec.add_dependency 'rubocop-performance'
end
