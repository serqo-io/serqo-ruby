Gem::Specification.new do |spec|
  spec.name = "serqo"
  spec.version = "0.1.3"
  spec.summary = "Official Ruby client for the Serqo Search API"
  spec.description = "A dependency-free HTTP client for the public Serqo Search API."
  spec.authors = ["Serqo"]
  spec.license = "MIT"
  spec.homepage = "https://serqo.io?utm_source=rubygems&utm_medium=package&utm_campaign=sdk-ruby"
  spec.required_ruby_version = ">= 3.1"
  spec.files = Dir["lib/**/*.rb", "README.md", "API.md", "LICENSE"]
  spec.require_paths = ["lib"]
  spec.metadata["homepage_uri"] = "https://serqo.io?utm_source=rubygems&utm_medium=package&utm_campaign=sdk-ruby"
  spec.metadata["source_code_uri"] = "https://github.com/serqo-io/serqo-ruby"
  spec.metadata["documentation_uri"] = "https://serqo.io/docs?utm_source=rubygems&utm_medium=package&utm_campaign=sdk-ruby"
  spec.metadata["bug_tracker_uri"] = "https://github.com/serqo-io/serqo-ruby/issues"
end
