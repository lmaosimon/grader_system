currentlySelected = [];

function eventHandler(id)
{
	console.log(typeof(id));

	if (currentlySelected.includes(id))
	{
		currentlySelected.splice(currentlySelected.indexOf(id),1);
		document.getElementById(id).style.borderColor = "transparent";
	}
	else
	{
		currentlySelected.push(id);
		document.getElementById(id).style.border = "medium solid #0000FF";

	}
	console.log (currentlySelected.length);

	// //for some reason this has to be done
	// var aryLength = 0;
	// for (var idd in currentlySelected)
	// {
	// 	if (typeof(idd) == typeof(5))
	// 	{
	// 		aryLength +=1;
	// 	}
	// }
	// console.log (aryLength);

	if (currentlySelected.length >= 3)
	{
		evalSelected(currentlySelected);



		
		document.getElementById(currentlySelected[0].toString()).style.borderColor = "transparent";
		document.getElementById(currentlySelected[1].toString()).style.borderColor = "transparent";
		document.getElementById(currentlySelected[2].toString()).style.borderColor = "transparent";

		console.log(currentlySelected[0]);
		console.log(currentlySelected[1]);
		console.log(currentlySelected[2]);

		currentlySelected = [];
		aryLength = 0;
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