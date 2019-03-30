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
    

    if (i == 1)
    {
    	drawCards();
    }
    else
    {
    	clearTable();
    }
    
    
    i = 1;
}

function eventListener (id){
	//console.log(id);
	//kept seperate from event listener for testing purposes
    eventHandler(parseInt(id));
}