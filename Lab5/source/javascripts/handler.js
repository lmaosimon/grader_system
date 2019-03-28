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
		console.log (currentlySelected.length);
	}
	console.log (currentlySelected.length);
	if (false);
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
function updateTime(time)
{
	//currently not displayed;
}
function updateScore(points)
{
	document.getElementById("score").innerHTML = points;
}