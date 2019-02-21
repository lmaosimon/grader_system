require "mechanize"
require_relative "Section"

class ScrapeSpringCSE
  #TODO pass the parameter class_name
  # class_id = 'c' + class_name.map {|x| x[/\d+/]}
  #params:
  #arguments = an array of course sections
  def get_section(arguments)
    formated_args = []
    for arg in arguments
      formated_args << arg.downcase().delete("se")
    end
    #use the Mechanize gem
    mechanize = Mechanize.new
    page = mechanize.get("https://web.cse.ohio-state.edu/oportal/schedule_display")
    #use c1110 example to illustrate the functionality
    #refer to the div tag and table tag then group tag.

    for arg in formated_args
      table = page.css("##{arg} div table .group0, ##{arg} div table .group1")
      section_arr = []
      table_length = table.length
      0.upto(table_length - 1) do |i|
        cells = table[i].css("td")
        para_arr = []
        #pass the contents into the array
        for cell in cells
          para_arr << cell.content
        end
        #use another class to hold the values.
        single_section = Section.new(para_arr[0], para_arr[1], para_arr[2], para_arr[3], para_arr[4], para_arr[5], para_arr[6])
        section_arr << single_section
      end
      0.upto(table_length - 1) do |i|
        puts section_arr[i].class_num.to_s + "  " + section_arr[i].component.to_s + "  " +
               section_arr[i].location.to_s + "  " + section_arr[i].times.to_s + "  " + section_arr[i].instructor.to_s + "  " +
               section_arr[i].session.to_s + "  " + section_arr[i].topic.to_s
      end
      puts "MOOOO"
    end
  end
end

#testing purposes
moo = ScrapeSpringCSE.new
arguments = ["CSE3901", "CSE3902", "CSE3903"]
moo.get_section(arguments)
