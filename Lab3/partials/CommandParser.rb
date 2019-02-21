#checks for valid commands inputed by the user, but does not check for valid arguments
#@author: Vannaroth Ngoc
class CommandParser
  #hash of valid action and their descriptions.
  @@VALID_ACTIONS = {
    "get course" => "Grabs info about desired courses ex.) get course->CSE3901 CSE3902 CSE3903",
    "get syllabus" => "Downloads the syllabus associated with specified class ex.) get syllabus->CSE3901 CSE3902 CSE3903",
    "search" => "Will look at all the classes with the specified keywords ex.) search->graphics",
  }

  #Checks whether a string is a valid command. A valid command is three portions with no spaces between; an action, '->' string, and argument ex.) search->design
  #@param:
  #command = the command string inputted by the user
  #@Returns: a boolean whether it is a valid command
  def valid?(command)
    valid_command = false
    command_seperated = command.partition(/->/)
    arrow_present = command_seperated[1] == "->"

    #Nested if-else statements first checks if there is an arrow THEN valid action THEN valid arguments
    #if any of them are not valid it will stop checking the rest of the requirements and will return false
    if !arrow_present
      puts "\033[91mERROR: There is no '->' in the command!\033[00m"
    else
      action_valid = @@VALID_ACTIONS.has_key?(command_seperated[0].downcase)
      if !action_valid
        puts("\033[91mERROR: #{command_seperated[0]} is not a valid command!\033[00m")
      else
        argument_valid = CommandParser.argument?(command_seperated[0], command_seperated[2].split(" "))
        if argument_valid
          valid_command = true #successfully passed all requirements
        end
      end
    end
    return valid_command
  end

  #checks to see whether the arguments are valid for the given action call
  #@requires: action is a valid action
  #@params:
  #action = a valid action
  #argument = an array of the inputted arguments
  def self.argument?(action, argument)
    valid_argument = false
    counter = 0
    if action == "search"
      valid_argument = true #default true because search will just print "No available classes" with the keywords that don't exist in any classes.
    else
      for arg in argument
        if arg.match(/(C|c)(S|s)(E|e)[\d]*/)
          counter += 1
        else
          puts("\033[91mERROR: #{arg} is not a valid command!\033[00m")
        end
      end
      valid_argument = counter == argument.size
    end
    return valid_argument
  end
end
