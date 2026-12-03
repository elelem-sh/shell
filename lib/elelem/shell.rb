# frozen_string_literal: true

require "elelem"
require "elelem/cli"

require_relative "shell/version"

require "elelem/tools"
require "elelem/mcp"
require "elelem/skills"
require "elelem/hub"
require "elelem/socket"
require "elelem/ghostty"

module Elelem
  module Shell
    def self.start(args, env: ENV)
      name = env["ELELEM_PROVIDER"].to_s.strip
      CLI.new(args, provider: name.empty? ? "default" : name).run
    end
  end
end

Elelem.configure do |config|
  config.provider(:default) do |**options|
    require "elelem/llama"
    Elelem::Config.build_provider("llama", **options)
  end
end
