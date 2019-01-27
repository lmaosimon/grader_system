require 'fileutils'
class GameSave
    def initialize(saveData)
      @saveData = saveData
    end

    def save_data
      @saveData
    end

    def test
      puts("hello World!")
    end

    #Creates save file
    def create()
      print "Enter a name for your save file: "
      save_name = gets.chomp
      FileUtils.mkdir_p './saves' #will only do something if folder does not exist
      save_pathway = "./saves/#{save_name}"
      created_already = File.file?(save_pathway)

      if !created_already
        FileUtils.touch "./saves/#{save_name}"
      else
        #Lets user decide whether or not to override save file.
        while created_already
          print "#{save_name} save file already exists would you like to overwrite [y/n]? "
          overide_choice = gets.chomp.downcase
          overide_choice_valid = (overide_choice === 'y' || overide_choice === 'n' ? true : false)

          #Handles if player enters an incorrect option for override save input.
          while (!overide_choice_valid)
            puts ""
            puts "#{overide_choice} is an invalid choice try again!"
            print "Would you like to save your current process [y/n]? "
            overide_choice = gets.chomp.downcase
            overide_choice_valid = (overide_choice === 'y' || overide_choice === 'n' ? true : false)
          end

          if overide_choice === 'y'
            File.delete(save_pathway) #Needed because touch method does not overwrite files
            FileUtils.touch "./saves/#{save_name}"
            created_already = false
          else
            counter = 1

            #loop makes sure the pathway is unique to create a new file
            while(created_already)
              created_already = File.file?("#{save_pathway}#{counter}")
              if(!created_already)
                save_pathway << counter.to_s
              else
                counter += 1
              end
            end
            FileUtils.touch(save_pathway)
          end
        end
      end

      puts "\n"
      puts "Successfully created save file."
      puts "Thanks for playing, don't stay away for too long!"
      puts "Current Score: #{point_counter}"
      
    end

    #Given a string loads the designated save file
    def load(saveName)
    end

    #will output saves the user has
    def list_saves

    end
end