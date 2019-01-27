require './GameSave.rb'
require './Card.rb'

class Main
  point_counter = 0
  deck = Array.new
  current_cards = Array.new
  numbers = [1,2,3]
  symbols = ["diamond","squiggle", "oval"]
  shading = ["solid", "striped", "open"]
  colors = ["red", "green", "purple"]
  puts"Let's play Set!"
  sleep(1)
  puts "Current Points: #{point_counter} \n"
  sleep(1)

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
  for i in 1..12 do
    #adds 12 random cards to current hand while removing them from the deck
    current_cards.push(deck.delete_at(rand(deck.length)))
  end

=begin
  yo = {points: point_counter, cards_in_deck: deck, cards_layed_out: current_cards}
  save_file = GameSave.new(yo)
=end

  #game loop continues until deck is empty or game is ended
  continue_game = true
  while deck.size > 0 && continue_game

    #prints out current hand with two different loops for formatting
    puts "#{deck.size} extra cards remaining"
    for i in 0..8 do
    puts "#{i+1}:   #{current_cards[i]}"
    end
    for i in 9..11 do
      puts "#{i+1}:  #{current_cards[i]}"
    end

    #sets first to input, forced to be 12 or under
    puts " \nChoose cards, enter a negative number or 0 to exit"
    print "first: "
    first = gets.chomp.to_i - 1
    while first > 11
      puts 'Please pick a number between 1 and 12'
      first = gets.chomp.to_i - 1
    end

    #sets second to input, forced to be 12 or under
    print "second: "
    second = gets.chomp.to_i - 1
    while second > 11
      puts 'Please pick a number between 1 and 12'
      second = gets.chomp.to_i - 1
    end

    #sets third to input, forced to be 12 or under
    print "third: "
    third = gets.chomp.to_i - 1
    while third > 11
      puts 'Please pick a number between 1 and 12'
      third = gets.chomp.to_i - 1
    end


    #if any of the inputs are 0 or under, skips if statement, setting continue_game to false and ending the game
    if first >= 0 && second >= 0 && third >= 0
      if current_cards[first].set?(current_cards[second],current_cards[third])
        puts 'It\'s a match!'
        puts '+1 point'
        point_counter += 1
        puts "Current Points: #{point_counter}"
        current_cards[first] = deck.delete_at(rand(deck.length))
        current_cards[second] = deck.delete_at(rand(deck.length))
        current_cards[third] = deck.delete_at(rand(deck.length))
      else
        puts 'Not a match!'
        puts '-1 point'
        point_counter -= 1
        puts "Current Points: #{point_counter}"
      end
      puts ' '
      sleep(1)
    else
      continue_game = false
    end


  end
  puts ' '
  if deck.size <= 0
    puts "No more cards, the game is now over"
  end

  print "Would you like to save your current process [y/n]? "
  save_game_choice = gets.chomp.downcase
  save_choice_valid = (save_game_choice === 'y' || save_game_choice === 'n' ? true : false)
  while (!save_choice_valid)
    puts ""
    puts "#{save_game_choice} is an invalid choice try again!"
    print "Would you like to save your current process [y/n]? "
    save_game_choice = gets.chomp.downcase
    save_choice_valid = (save_game_choice === 'y' || save_game_choice === 'n' ? true : false)
  end

  if save_game_choice === 'y'
    game_data = {points: point_counter, cards_in_deck: deck, cards_layed_out: current_cards}
    save_file = GameSave.new(game_data)
    save_file.create()
  else
    puts "Thanks for playing!"
    puts "Final Score: #{point_counter}"
  end
  
end

