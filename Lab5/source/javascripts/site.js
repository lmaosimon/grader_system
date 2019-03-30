i = 0;
function gameStarter(){


    i++;
    /*
    $("#score").html("Score: " + i);
    $("#match-btn").notify("It's a match!",{className:'success', position:"right", autoHideDelay:1500});
    */

    
    var el = document.getElementById('start-btn');
    el.remove();
    el = document.getElementsByTagName('body')[0];
    el.currentNode.insertAdjacentHTML('beforeend', '<button id = "no-match-btn" onclick = "eventListener($(this).attr(\'id\'))">No Possible Matches</button>');
    

	init();

	//temp
	/*
	currentlySelected = [];
	
    drawCards();
    */
}

function eventListener (id){
	if (id == "start-btn")
	{
		gameStarter();
	}
	else if (id == "no-match-btn")
	{
		matchPossible()
	}
	else
	{
		cardHandler(parseInt(id));
	}
    
}



