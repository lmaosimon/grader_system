currentlySelected = [];

function eventHandler(id)
{
	console.log(typeof(id));

	if (currentlySelected.includes(id))
	{
		currentlyselected.splice(currentlySelected.indexOf(id),1);
	}
	else
	{
		currentlySelected.push(id);

	}
	console.log (currentlySelected.length);
	var aryLength = 0;
	for (idd in currentlySelected)
	{
		if typeof(idd) == typeof(5);
	}
	if (if aryLength >= 3);
	{
		//evalSelected(currentlySelected);
		console.log(currentlySelected[0]);
		console.log(currentlySelected[1]);
		console.log(currentlySelected[2]);
		currentlySelected = [];
	}
}

function drawCards()
{
	for (card in current_cards)
	{
		//draw
	}
}
function updateTime(time)
{
	//currently not displayed;
}
function updateScore(points)
{
	document.getElementById("score").innerHTML = points;
}