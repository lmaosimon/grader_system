i = 0;



/*
* Controller
*/



function eventListener (id){
	if (id == "start-btn")
	{
		setGameStartView();
		init();
	}
	else if (id == "no-match-btn")
	{
		alert(matchPossible());
	}
	else
	{
		cardHandler(parseInt(id));
	}
    
}



