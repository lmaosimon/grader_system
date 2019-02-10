require "mechanize"
require "nokogiri"
require "pdf-reader"
require "./partials/CourseInfo.rb"

class Main
  #hash of valid commands and their descriptions.
  valid_commands = {
    "get course" => "Grabs info about desired courses ex.) get course -CSE3901 CSE3902 CSE3903",
  }
end
