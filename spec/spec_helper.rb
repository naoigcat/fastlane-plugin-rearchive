$LOAD_PATH.unshift(File.expand_path("../lib", __dir__))

require "simplecov"

# SimpleCov.minimum_coverage 95
SimpleCov.start

# This module is only used to check the environment is currently a testing env
module SpecHelper
end

require "ostruct"
require "fastlane" # to import the Action super class
require "fastlane/plugin/rearchive" # import the actual plugin

FastlaneCore::UI.message("Logging disabled") unless ENV.fetch("DEBUG", false)
Fastlane.load_actions # load other actions (in case your plugin calls other actions or shared values)
