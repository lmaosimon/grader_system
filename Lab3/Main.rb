require "mechanize"
require "nokogiri"
require "pdf-reader"
require_relative "./partials/CourseInfo.rb"
require_relative "./partials/classSearch.rb"
require_relative "./partials/CommandParser.rb"

class Main
  puts "Lab 3: Web Scraper"
  puts "Valid Commands:"
  puts "get course: " +CommandParser.VALID_ACTIONS["get course"]
  puts "get syllabus: " +CommandParser.VALID_ACTIONS["get syllabus"]
  puts "search: " +CommandParser.VALID_ACTIONS["search"]
  puts "get section: " +CommandParser.VALID_ACTIONS["get section"]
  puts "quit: " +CommandParser.VALID_ACTIONS["quit"]
  #recieves user input and checks for validity, if not valid repeats prompt
  puts "\nEnter Command:"
  input = gets.chomp
  while (input != "quit" && !CommandParser.valid?(input)) do
        puts "Enter Command: "
        input = gets.chomp
  end

  action = CommandParser.action(input)
  parameters = CommandParser.argument(input)
  while action != "quit" do

    #executes command based on user input
    case action
    when "search"
      classSearch(parameters[0])
    when "get course"
        #get course
    when "get section"
        #get section
    when "get syllabus"
        #get syllabus
    end
    puts ''
    puts "Enter Command:"
    input = gets.chomp
    while (input != "quit" && !CommandParser.valid?(input)) do
      puts "Enter Command: "
      input = gets.chomp
    end
    action = CommandParser.action(input)
    parameters = CommandParser.argument(input)
  end
  puts 'Goodbye!'
end
