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
		console.log("pushing: " + currentlySelected.push(id));
	}
	
	if (currentlySelected.length === 3);
	{
		//evalSelected(currentlySelected);
		console.log("length 3 detected");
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