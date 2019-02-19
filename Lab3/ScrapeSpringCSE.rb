require 'mechanize'
require_relative 'Section'


class ScrapeSpringCSE
  #use the Mechanize gem
  mechanize = Mechanize.new
  page = mechanize.get('https://web.cse.ohio-state.edu/oportal/schedule_display')

  #TODO pass the parameter class_name
  # class_id = 'c' + class_name.map {|x| x[/\d+/]}

  #use c1110 example to illustrate the functionality
  #refer to the div tag and table tag then group tag.
  table = page.css("#c1110 div table .group0, #c1110 div table .group1")
  section_arr = []
  table_lenght = table.length
  0.upto(table_lenght - 1) do |i|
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
  0.upto(table_lenght - 1) do |i|
    puts section_arr[i].class_num.to_s + '  ' + section_arr[i].component.to_s + '  ' +
    section_arr[i].location.to_s + '  ' + section_arr[i].times.to_s + '  ' + section_arr[i].instructor.to_s + '  ' +
    section_arr[i].session.to_s + '  ' + section_arr[i].topic.to_s
  end
end