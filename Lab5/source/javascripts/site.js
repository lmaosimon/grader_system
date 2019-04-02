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
	else if(id == "load-btn")
	{
		setLoadGameView();
	}
	else if (id == "no-match-btn")
	{
		matchPossible();
	}
	else if (id == "save-btn")
	{
		saveCookie();
	}
	else if (id == "back-btn")
	{
		setHomeView();
	}else
	{
		cardHandler(parseInt(id));
	}
}



