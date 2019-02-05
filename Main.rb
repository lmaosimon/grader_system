require "./GameSave.rb"
require "./Card.rb"

class Main
  set_display = ["        _            _          _       "]
  set_display.push "       / /\\         /\\ \\       /\\ \\     "
  set_display.push "      / /  \\       /  \\ \\      \\_\\ \\    "
  set_display.push "     / / /\\ \\__   / /\\ \\ \\     /\\__ \\   "
  set_display.push "    / / /\\ \\___\\ / / /\\ \\_\\   / /_ \\ \\  "
  set_display.push "    \\ \\ \\ \\/___// /_/_ \\/_/  / / /\\ \\ \\ "
  set_display.push "     \\ \\ \\     / /____/\\    / / /  \\/_/ "
  set_display.push " _    \\ \\ \\   / /\\____\\/   / / /        "
  set_display.push "/_/\\__/ / /  / / /______  / / /         "
  set_display.push "\\ \\/___/ /  / / /_______\\/_/ /          "
  set_display.push " \\_____\\/   \\/__________/\\_\\/           "
  set_display.push "\n"

  for line in set_display
    puts line
  end

  @load_data = nil
  new_game = true
  numbers = [1, 2, 3]
  symbols = ["diamond", "squiggle", "oval"]
  shading = ["solid", "striped", "open"]
  colors = ["red", "green", "purple"]
  num_cards = 11
  new_cards = false
  extra_card_one = 0
  extra_card_two = 0
  point_counter = 0
  deck = Array.new
  current_cards = Array.new
  sleep(1)
  saves_dir_created = File.directory? "./saves"
  if saves_dir_created
    print "Would you like to load a save file [y/n]? "
    load_game_choice = gets.chomp.downcase
    load_choice_valid = (load_game_choice === "y" || load_game_choice === "n" ? true : false)
    #prevents an invalid option for whether to load a game
    while (!load_choice_valid)
      puts ""
      puts "#{load_game_choice} is an invalid choice try again!"
      print "Would you like to load a save file [y/n]? "
      load_game_choice = gets.chomp.downcase
      load_choice_valid = (load_game_choice === "y" || load_game_choice === "n" ? true : false)
    end

    if load_game_choice === "y"
      print "Enter the name of the save file: "
      save_name = gets.chomp
      save_pathway = "./saves/#{save_name}"
      created_already = File.file?(save_pathway)
      failed_attempts = -1

      if !created_already
        failed_attempts = 1
      end
      #prevents from a nonexistant save file as input and if too many attempts will start a new game
      while ((failed_attempts < 3) && (failed_attempts >= 0))
        puts "\nThe #{save_name} save file does not exist:"
        print "Please enter the name of a valid save file: "
        save_name = gets.chomp
        save_pathway = "./saves/#{save_name}"
        created_already = File.file?(save_pathway)
        if !created_already
          failed_attempts += 1
        else
          failed_attempts = -1
        end
      end

      if failed_attempts < 3
        @load_data = GameSave.load(save_name)
        new_game = false
      else
        puts "Too many failed attempts to load a save file, starting a new game...\n\n"
      end
    end
  end

  if (!new_game)
    point_counter = @load_data[:load_points]
    deck_data = @load_data[:load_deck]
    #reloads the save deck
    while (deck_data.size > 0)
      number = deck_data.shift
      symbol = deck_data.shift
      shade = deck_data.shift
      color = deck_data.shift
      deck.push(Card.new(number, symbol, shade, color))
    end
    hand_data = @load_data[:load_hand]
    #reloads options available for player at the time of saving
    while (hand_data.size > 0)
      number = hand_data.shift
      symbol = hand_data.shift
      shade = hand_data.shift
      color = hand_data.shift
      hand_data.shift #uneeded object entry
      current_cards.push(Card.new(number, symbol, shade, color))
    end
  else
    #fills deck with cards
    numbers.each do |number|
      symbols.each do |symbol|
        shading.each do |shade|
          colors.each do |color|
            deck.push(Card.new(number, symbol, shade, color))
          end
        end
      end
    end
    for i in 1..12
      #adds 12 random cards to current hand while removing them from the deck
      current_cards.push(deck.delete_at(rand(deck.length)))
    end
  end
  puts "\n\nCurrent Points: #{point_counter} \n"
  sleep(1)

  #game loop continues until deck is empty or game is ended
  continue_game = true
  while continue_game

    #prints out current hand with two different loops for formatting
    puts "#{deck.size} extra cards remaining"
    for i in 0..8
      puts "#{i + 1}:   #{current_cards[i]}"
    end
    for i in 9..num_cards
      puts "#{i + 1}:  #{current_cards[i]}"
    end

    #sets first to input, forced to be 12 or under
    puts " \nChoose cards, enter a negative number to exit or 0 if there are no matches"
    print "first: "
    first = gets.chomp.to_i - 1
    while first > num_cards
      puts "Please pick a number between 1 and 12"
      first = gets.chomp.to_i - 1
    end

    if first + 1 == 0 #checking to see if there is actually a match or not
      for i in 0..num_cards
        if current_cards[i] != ""
          for k in 0..num_cards
            if current_cards[k] != ""
              if k != i
                for m in 0..num_cards
                  if current_cards[m] != ""
                    if m != k || m != i
                      if current_cards[i].set?(current_cards[k], current_cards[m])
                        new_cards = true
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
      if new_cards
        new_cards = false
        puts "There is a match, look harder."
        sleep(1)
      else
        if deck.size <= 0
          continue_game = false
        else
          puts "Correct, 3 more cards will be added"
          num_cards = num_cards + 3
          current_cards[num_cards - 2] = deck.delete_at(rand(deck.length))
          current_cards[num_cards - 1] = deck.delete_at(rand(deck.length))
          current_cards[num_cards] = deck.delete_at(rand(deck.length))
        end
      end
    else
      first < -1 ? break : {}
      #sets second to input, forced to be 12 or under
      print "second: "
      second = gets.chomp.to_i - 1
      while second > num_cards || second < 0 || second == first
        puts "Please pick a number between 1 and #{num_cards + 1} and a number different from your first"
        second = gets.chomp.to_i - 1
      end

      #sets third to input, forced to be 12 or under
      print "third: "
      third = gets.chomp.to_i - 1
      while third > num_cards || third < 0 || third == first || third == second
        puts "Please pick a number between 1 and #{num_cards + 1} and a number different from your first two numbers"
        third = gets.chomp.to_i - 1
      end

      #if any of the inputs are 0 or under, skips if statement, setting continue_game to false and ending the game
      if first >= 0 && second >= 0 && third >= 0
        if current_cards[first].set?(current_cards[second], current_cards[third])
          puts 'It\'s a match!'
          puts "+1 point"
          point_counter += 1
          puts "Current Points: #{point_counter}"
          if num_cards > 11 #this reduces the showing card size by 3 if the card field is greater than 12
            num_cards = num_cards - 3
            if first < num_cards
              if second != num_cards + 1 && third != num_cards + 1
                current_cards[first] = current_cards[num_cards + 1]
                extra_card_one = 1
              elsif second != num_cards + 2 && third != num_cards + 2
                current_cards[first] = current_cards[num_cards + 2]
                extra_card_one = 2
              else
                current_cards[first] = current_cards[num_cards + 3]
                extra_card_one = 3
              end
            end

            if second < num_cards
              if first != num_cards + 1 && third != num_cards + 1 && extra_card_one != 1
                current_cards[second] = current_cards[num_cards + 1]
                extra_card_two = 1
              elsif first != num_cards + 2 && third != num_cards + 2 && extra_card_one != 2
                current_cards[second] = current_cards[num_cards + 2]
                extra_card_two = 2
              elsif extra_card_one != 3
                current_cards[second] = current_cards[num_cards + 3]
                extra_card_two = 3
              end
            end

            if third < num_cards
              if first != num_cards + 1 && second != num_cards + 1 && extra_card_one != 1 && extra_card_two != 1
                current_cards[third] = current_cards[num_cards + 1]
              elsif first != num_cards + 2 && second != num_cards + 2 && extra_card_one != 2 && extra_card_two != 2
                current_cards[third] = current_cards[num_cards + 2]
              elsif extra_card_one != 3 && extra_card_two != 3
                current_cards[third] = current_cards[num_cards + 3]
              end
            end
            extra_card_one = 0		# resetting both values incase this happens again
            extra_card_two = 0
          elsif deck.size > 0
            current_cards[first] = deck.delete_at(rand(deck.length))
            current_cards[second] = deck.delete_at(rand(deck.length))
            current_cards[third] = deck.delete_at(rand(deck.length))
          else
            current_cards[first] = ""
            current_cards[second] = ""
            current_cards[third] = ""
          end
        else
          puts "Not a match!"
          puts "-1 point"
          point_counter -= 1
          puts "Current Points: #{point_counter}"
        end
        puts " "
        sleep(1)
      else
        continue_game = false
      end
    end
  end
  #only accepts if the game is quit
  if first < 0 || second < 0 || third < 0
    puts "now exiting..."
    sleep(1)
  end
  puts " "
  if deck.size <= 0
    puts "Congratulations, no more matches, the game is now over!"
  else
    print "Would you like to save your current process [y/n]? "
    save_game_choice = gets.chomp.downcase
    save_choice_valid = (save_game_choice === "y" || save_game_choice === "n" ? true : false)
    #will keep prompting user until they respond with 'y' or 'n'
    while (!save_choice_valid)
      puts ""
      puts "#{save_game_choice} is an invalid choice try again!"
      print "Would you like to save your current process [y/n]? "
      save_game_choice = gets.chomp.downcase
      save_choice_valid = (save_game_choice === "y" || save_game_choice === "n" ? true : false)
    end

    if save_game_choice === "y"
      game_data = {points: point_counter, cards_in_deck: deck, cards_layed_out: current_cards}
      save_file = GameSave.new(game_data)
      save_file.create()
    else
      puts "Thanks for playing!"
      puts "Final Score: #{point_counter}"
    end
  end
end
