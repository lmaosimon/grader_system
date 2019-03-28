class Card{
  constructor(number, symbol, shading, colors)
  {
    this.number = number.toString();
    this.symbol = symbol.toString();
    this.shade = shading.toString();
    this.color = colors.toString();
    this.object = null;
   }
  

  get number(){
    return this.number;
  }

  get symbol(){
    return this.symbol;
  }

  get shade(){
    return this.shade;
  }

  get color(){
    return this.color;
  }

  produce_object()
  {
	    switch (this.symbol) {
		    case "diamond":
		      switch (this.shade) {
			      case "solid":
			        this.object = "♦"
			      case "striped":
			        this.object = "⬙"
			      case "open":
			        this.object = "◇"
			    }
		    case "squiggle":
		      switch (this.shade){
			      case "solid":
			        this.object = "■"
			      case "striped":
			        this.object = "⬓"
			      case "open":
			        this.object = "□"
			    }
		    case "oval":
		      switch (this.shade){
			      case "solid":
			        this.object = "●"
			      case "striped":
			        this.object = "◒"
			      case "open":
			        this.object = "○"
			    }
	    }
  }


  isSet(card_b, card_c){
    var isSet = true
    //assume it's a set until proven otherwise
    isSet &= ((this.number == card_b.number && card_b.number == card_c.number) || (this.number != card_b.number && card_b.number != card_c.number && this.number != card_c.number))
    isSet &= ((this.symbol == card_b.symbol && card_b.symbol == card_c.symbol) || (this.symbol != card_b.symbol && card_b.symbol != card_c.symbol && this.symbol != card_c.symbol))
    isSet &= ((this.shade == card_b.shade && card_b.shade == card_c.shade) || (this.shade != card_b.shade && card_b.shade != card_c.shade && this.shade != card_c.shade))
    isSet &= ((this.color == card_b.color && card_b.color == card_c.color) || (this.color != card_b.color && card_b.color != card_c.color && this.color != card_c.color))
    return isSet
  }

  //looks at an array of cards and determines if there is a set among them
  static set_available(cards_array){
    var possible_set = false;
    for (var i = 0; i < cards_array.length; i++){
      if (cards_array[i] != ""){
        for (var k = 0; k < cards_array.length; k++){
          if (cards_array[k] != ""){
            if (k != i){
              for (var m = 0; m < cards_array.length; m++){
                if (cards_array[m] != ""){
                  if (m != k && m != i) {
                    if (!(cards_array[i] == null) && !(cards_array[k] == null) && !(cards_array[m] == null)){
                      if (cards_array[i].isSet(cards_array[k], cards_array[m])) {
                        possible_set = true
                        return possible_set
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
    return possible_set
  }
}