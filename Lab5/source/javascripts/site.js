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
		loadCookie();
	}
	else if (id == "no-match-btn")
	{
		matchPossible();
	}
	else if (id == "save-btn")
	{
		saveCookie();
	}
	else
	{
		cardHandler(parseInt(id));
	}
}



