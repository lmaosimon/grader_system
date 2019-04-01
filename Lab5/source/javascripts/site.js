i = 0;



/*
* Controller
*/



function eventListener (id){
	if (id == "start-btn")
	{
		setGameStartView();
		init();
	}else if(id == "load-btn"){
		console.log("Loading game...")
	}
	else if (id == "no-match-btn")
	{
		matchPossible();
	}
	else
	{
		cardHandler(parseInt(id));
	}
    
}



