#!/usr/bin/env ruby
# frozen_string_literal: true

# Rewrite attribution parameters on serqo.io links in a README that is about to be packaged.
#
# Repository READMEs use `utm_source=github&utm_medium=readme`. RubyGems renders the same README,
# so GitHub attribution would misreport gem-page clicks. The release workflow runs this script
# immediately before `gem build` so the packaged README uses `utm_source=rubygems&utm_medium=package`.
# It modifies the working copy in the ephemeral CI workspace; do not commit the rewritten file.
#
# Usage: ruby scripts/rewrite_readme_utm.rb <source> <medium> <campaign> [file]

require 'uri'

TOKEN = /\A[a-z0-9][a-z0-9-]*\z/
LINK_RE = /(\]\()(https:\/\/serqo\.io[^)\s]*)/
AUTOLINK_RE = /<(https:\/\/serqo\.io[^>\s]*)>/

def rewrite_url(raw, source, medium, campaign)
  uri = URI.parse(raw)
  return raw unless uri.is_a?(URI::HTTPS) && uri.host == 'serqo.io'

  # README-position content/term are dropped so package attribution stays consistent.
  params = URI.decode_www_form(uri.query.to_s).reject do |key, _value|
    %w[utm_source utm_medium utm_campaign utm_content utm_term].include?(key)
  end
  params += [['utm_source', source], ['utm_medium', medium], ['utm_campaign', campaign]]
  uri.query = URI.encode_www_form(params)
  uri.to_s
rescue URI::InvalidURIError
  raw
end

def rewrite_markdown(text, source, medium, campaign)
  in_fence = false
  text.split("\n", -1).map do |line|
    if line.match?(/^\s*(```|~~~)/)
      in_fence = !in_fence
      next line
    end
    next line if in_fence

    line = line.gsub(LINK_RE) { |match| Regexp.last_match(1) + rewrite_url(Regexp.last_match(2), source, medium, campaign) }
    line.gsub(AUTOLINK_RE) { |_match| '<' + rewrite_url(Regexp.last_match(1), source, medium, campaign) + '>' }
  end.join("\n")
end

if ARGV.length < 3 || !ARGV[0, 3].all? { |value| value.match?(TOKEN) }
  warn 'Usage: ruby scripts/rewrite_readme_utm.rb <source> <medium> <campaign> [file]'
  exit 1
end

source, medium, campaign = ARGV[0, 3]
path = ARGV[3] || 'README.md'
original = File.read(path, encoding: 'UTF-8')
updated = rewrite_markdown(original, source, medium, campaign)
File.write(path, updated, encoding: 'UTF-8') if updated != original
