i = 0;

function gameStart (){


    i++;
    /*
    $("#score").html("Score: " + i);
    $("#match-btn").notify("It's a match!",{className:'success', position:"right", autoHideDelay:1500});
    */

    /*
    var el = document.getElementById('start-btn');
    el.remove();
	init();
    */
    var id = 1;
	numbers.forEach(function(number) {
  		symbols.forEach(function(symbol) {
    		shading.forEach(function(shade) {
      			colors.forEach(function(color) {
          			console.log (id + ": " + color + ", " + symbol + ", " + shade + ", " + number);id += 1;
      			});
    		});
 		});
	});

    //drawCards();
}

function eventListener (id){
	//console.log(id);
	//kept seperate from event listener for testing purposes
    eventHandler(parseInt(id));
}