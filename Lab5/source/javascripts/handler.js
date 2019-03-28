currentlySelected = [];

function eventHandler(id)
{
	if (!currentlySelected.includes(id))
	{
		currentlySelected.push(id);
	}
	else
	{
		currentlyselected.splice(currentlySelected.indexOf(id),1);
	}
	
	if (currentlySelected.length = 3);
	{
		//evalSelected(currentlySelected);
		alert(currentlySelected.length);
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
updateTime(time)
{
	//currently not displayed;
}
function updateScore(points)
{
	document.getElementById("score").innerHTML = points;
}