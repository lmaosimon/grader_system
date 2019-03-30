i = 0;

function gameStart (){


    i++;
    /*
    $("#score").html("Score: " + i);
    $("#match-btn").notify("It's a match!",{className:'success', position:"right", autoHideDelay:1500});
    */

    
    var el = document.getElementById('start-btn');
    el.remove();


	//init();

	currentlySelected = [];
	clearTable();
    drawCards();
}

function eventListener (id){
	if (id == "start-btn")
	{
		gameStart();
	}
	else
	{
		cardHandler(parseInt(id));
	}
    
}



