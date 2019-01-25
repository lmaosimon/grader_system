class Main

  class Card
    def initialize(number, symbol, shading, colors)
      @number = number.to_s
      @symbol = symbol.to_s
      @shade = shading.to_s
      @color = colors.to_s
      @object
    end
    def number
      @number
    end
    def symbol
      @symbol
    end
    def shade
      @shade
    end
    def color
      @color
    end
    def produce_object
      case @symbol
      when "diamond"

        case @shade
        when "solid"
          @object = "♦"
        when "striped"
          @object = "⬙"
        when "open"
          @object = "◇"
        end
      when "squiggle"
        case @shade
        when "solid"
          @object = "■"
        when "striped"
          @object = "⬓"
        when "open"
          @object = "□"
        end
      when "oval"
        case @shade
        when "solid"
          @object = "●"
        when "striped"
          @object = "◒"
        when "open"
          @object = "○"
        end
      else
        @object = "error"
      end


    end
    def to_s
      self.produce_object
      #@number.to_s + ' ' + @symbol.to_s + ' ' + @shade.to_s + ' ' + @color.to_s + @object.to_s
      String output = ''
      _number = @number.to_i
      while _number > 0
        output += @object + ' '
        _number -= 1
      end
      case @color
      when "red"
        output = "\033[91m#{output}\033[00m"

      when "green"
        output = "\033[92m#{output}\033[00m"
      when "purple"
        output = "\033[95m#{output}\033[00m"
      end


    end
    def set?(card_b, card_c)
      isSet = true
      #assume it's a set until proven otherwise
      isSet &= ((@number == card_b.number && card_b.number == card_c.number) || (@number != card_b.number && card_b.number != card_c.number && @number != card_c.number))
      isSet &= ((@symbol == card_b.symbol && card_b.symbol == card_c.symbol) || (@symbol != card_b.symbol && card_b.symbol != card_c.symbol && @symbol != card_c.symbol))
      isSet &= ((@shade == card_b.shade && card_b.shade == card_c.shade) || (@shade != card_b.shade && card_b.shade != card_c.shade && @shade != card_c.shade))
      isSet &= ((@color == card_b.color && card_b.color == card_c.color) || (@color != card_b.color && card_b.color != card_c.color && @color != card_c.color))
      return isSet
    end
  end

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
  puts "Thanks for playing!"
  puts "Final Score: #{point_counter}"
end

