var load_data = null;
var new_game = true;
var numbers = [1, 2, 3];
var symbols = ["diamond", "squiggle", "oval"];
var shading = ["solid", "striped", "open"];
var colors = ["red", "green", "purple"];
var num_cards = 11;
var new_cards = false;
var extra_card_one = 0;
var extra_card_two = 0;
var point_counter = 0;
var deck = [];
var current_cards = [];
var each_time; //sets up the array to store the each round time

//saves_dir_created = File.directory? "./saves"
/*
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
  num_cards = current_cards.size - 1
end
#loads up all the times before the game was saved and exited
for save_file_times in @load_data[:load_timer]
  each_time.push(save_file_times.to_f) #Need to convert string to float format for time
end
else
*/

//fills deck with cards

for (var number in numbers)
{
	for (var symbol in symbols)
	{
		for (var shade in shading)
		{
			for (var color in colors)
			{
				deck.push(new card(number,symbol,color));
			}
		}
	}
}


//adds 12 random cards to current hand while removing them from the deck
for (i = 0; i < 12; i++)
 {
 	var ri = Math.floor(Math.random() * deck.length); // Random index in array
	var rs = my_array.splice(ri, 1); // Splice out a random card from the deck
  	current_cards.push(rs);
 }



//puts "\n\nCurrent Points: #{point_counter} \n"

//game loop continues until deck is empty or game is ended
var continue_game = true;
while (continue_game)
{
	/*
	prints out current hand with two different loops for formatting
	puts "#{deck.size} extra cards remaining"
	for i in 0..8
	  puts "#{i + 1}:   #{current_cards[i]}"
	end
	for i in 9..num_cards
	  puts "#{i + 1}:  #{current_cards[i]}"
	end
	*/

	/*
	#sets up the timer.
	start_time = Time.now

	*/

	/*
	#sets first to input, forced to be 12 or under
	puts " \nChoose cards, enter a negative number to exit or 0 if there are no matches"
	print "first: "
	first = gets.chomp.to_i - 1
	while first > num_cards
	  puts "Please pick a number between 1 and 12"
	  first = gets.chomp.to_i - 1
	end
	*/
	if first + 1 == 0 #checking to see if there is actually a match or not
	  new_cards = Card.set_available?(current_cards)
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

	  #end of the time.
	  end_time = Time.now
	  time = end_time - start_time
	  #if any of the inputs are 0 or under, skips if statement, setting continue_game to false and ending the game
	  if first >= 0 && second >= 0 && third >= 0
	    #checks for nil in case user chooses emtpy choice when there is 9 or less in the current hand.
	    if (!current_cards[first].nil? && !current_cards[second].nil? && !current_cards[third].nil?)
	      if current_cards[first].isSet(current_cards[second], current_cards[third])
	        puts 'It\'s a match!'
	        puts "+1 point"
	        point_counter += 1
	        current_cards[first] = deck.delete_at(rand(deck.length))
	        current_cards[second] = deck.delete_at(rand(deck.length))
	        current_cards[third] = deck.delete_at(rand(deck.length))
	        puts "Current Points: #{point_counter}"
	        puts "Time to find a set: #{time.round(2)} seconds"
	        each_time.push(time)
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
	        end
	      else
	        puts "Not a match!"
	        puts "-1 point"
	        point_counter -= 1
	        each_time.push(time)
	        puts "Current Points: #{point_counter}"
	        puts "Time used: #{time.round(2)} seconds \n"
	      end
	    else
	      puts "\n\033[91mPlease try again and choose a non-empty choice!\033[00m\n"
	    end
	  end
	end
}

puts " "
if deck.size <= 0 && !Card.set_available?(current_cards)
puts "Congratulations, no more matches, the game is now over!"
puts "Final Score: #{point_counter}"
puts "Total time: #{each_time.inject(0) { |sum, x| sum + x }.round(2)} seconds\n"
else
puts "now exiting..."
sleep(1)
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
  game_data = {points: point_counter, cards_in_deck: deck, cards_layed_out: current_cards, timer_array: each_time}
  save_file = GameSave.new(game_data)
  save_file.create()
else
  puts "Thanks for playing!"
  puts "Final Score: #{point_counter}"
  puts "Total time: #{each_time.inject(0) { |sum, x| sum + x }.round(2)} seconds"
end
end
end