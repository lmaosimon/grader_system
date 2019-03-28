currentlySelected = [];

function eventHandler(id)
{
	console.log(id);
	//if (currentlySelected.includes(id))
	if (false)
	{
		currentlyselected.splice(currentlySelected.indexOf(id),1);
	}
	else
	{
		console.log("proper push");
		currentlySelected.push(id);
	}

	if (currentlySelected.length === 3);
	{
		//evalSelected(currentlySelected);
		alert(currentlySelected.length);
		alert(currentlySelected[0] + ", " + currentlySelected[1] + ", "+ currentlySelected[2]);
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