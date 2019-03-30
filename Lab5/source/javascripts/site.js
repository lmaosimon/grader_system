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
	for (var number in numbers)
	{
		for (var symbol in symbols)
		{
			for (var shade in shading)
			{
				for (var color in colors)
				{
					console.log (id + ": " + color.value + ", " + symbol.value + ", " + shade.value + ", " + number.value + ", ");
					
					deck.push(new Card(number,symbol,shade,color,id));
					id += 1;
				}
			}
		}
	}

    //drawCards();
}

function eventListener (id){
	//console.log(id);
	//kept seperate from event listener for testing purposes
    eventHandler(parseInt(id));
}