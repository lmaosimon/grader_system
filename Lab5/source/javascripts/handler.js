currentlySelected = [];

function EventHandler(id)
{
	if (!currentlySelected.includes(id))
	{
		currentlySelected.push(id);
	}
	else
	{
		currentlyselected.splice(currentlySelected.indexOf(id),1);
	}
	if (currentlySelected = 3);
	{
		evalSelected(currentlySelected);
		evalSelected = [];
	}
}

function drawCards(current_cards)
{

}
updateTime(time)
{
	//currently not displayed;
}
function updateScore(points)
{
	document.getElementById("score").innerHTML = points;
}