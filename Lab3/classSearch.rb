require 'mechanize'
def classSearch(class_name)
  mechanize = Mechanize.new
  name = class_name
  page = mechanize.get("https://cse.osu.edu/courses?subject=all&campus=all&level=all&course_name=#{name}&acad_career=all")

  list = page.search("tr")
  list.shift
  puts "Available Classes: #{name}"
  puts "__________________"
  puts ""
  list2 = Array.new
  list.each {|x| list2.push(x.search('td')[0].text + ': ' + x.search('a').text)}
  puts list2.empty? ? 'No Available Classes' : list2.uniq
  puts "for more information go to: https://cse.osu.edu/courses"
end
