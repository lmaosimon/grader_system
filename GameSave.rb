require 'fileutils'
=begin
  GameSave class contains methods that are necessary to load and save games of Set.
=end
class GameSave

    #save_data is a hash with the keys -> points, cards_in_deck, cards_layed_out, timer_array
    def initialize(save_data)
      @save_data = save_data
    end

    def save_data
      @save_data
    end

    #File type variable of the save file
    def save_file
      @save_file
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

      @save_file = File.open(save_pathway,'w')
      populate_save_file(@save_file)
      @save_file.close
      puts "\n"
      puts "Successfully created save file."
      puts "Thanks for playing, don't stay away for too long!"
      puts "Current Score: #{@save_data[:points]}"
      
    end

    #Takes the save_data object and fills the newly created save file
    private
    def populate_save_file (save_file)
      @save_file.write("Points: #{save_data[:points]}\n")
      @save_file.write("Cards in deck: #{save_data[:cards_in_deck]}\n")
      @save_file.write("Cards layed out: #{save_data[:cards_layed_out]}\n")
      @save_file.write("Times: #{save_data[:timer_array]}\n")
    end

    #Given a string loads the designated save file
    def self.load(saveName)
      begin
        load_file = File.open("./saves/#{saveName}",'r')
        points = /(-?\d+)/.match(load_file.gets).to_s.to_i

        #removes extra characters from save file strings with Regex and places them in an array.
        deck = load_file.gets.scan(/"."|"\w*"/)#Any string surrounded by quotation marks
        i = 0
        #removes quotations from values
        while(i < deck.size)
          deck[i].gsub!(/"/, '')
          i += 1
        end

        #removes extra characters from save file strings with Regex and places them in an array.
        load_current_hand = load_file.gets.scan(/"."|"\w*"/)#Any string surrounded by quotation marks
        j = 0
        #removes quotations from values
        while(j < load_current_hand.size)
          load_current_hand[j].gsub!(/"/, '')
          j += 1
        end

        #removes extra characters from save file strings with Regex and places them in an array.
        load_timer_array = load_file.gets.scan(/[\d]*\.[\d]*/)#Grabs floats in the string

        load_data = {load_points: points,load_deck: deck, load_hand: load_current_hand,load_timer: load_timer_array}
        return load_data

      rescue => exception
        puts exception
      end
    end
end