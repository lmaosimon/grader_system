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
		
		document.getElementById(currentlySelected[0]).style.borderColor = "transparent";
		document.getElementById(currentlySelected[1]).style.borderColor = "transparent";
		document.getElementById(currentlySelected[2]).style.borderColor = "transparent";
		

		console.log(currentlySelected[0]);
		console.log(currentlySelected[1]);
		console.log(currentlySelected[2]);

		//evalSelected(currentlySelected);

		currentlySelected = [];
		aryLength = 0;
	}
}

function drawCards()
{
	/*
	for (card in current_cards)
	{
		//draw
	}

	*/
	clearTable();

	var element = document.createElement("table");
	var currentNode = document.getElementById("tableDiv");;
	var temp;

	element.id = "cardTable";

	currentNode.appendChild(element);

	element = document.createElement("tbody");
	temp  = currentNode.appendChild(element);
	currentNode = temp;
	//puts cards in table, 4 in a row
	element = document.createElement("tr");
	temp  = currentNode.appendChild(element);
	currentNode = temp;

	element = document.createElement("td");
	temp  = currentNode.appendChild(element);
	currentNode = temp;


	

	for (i = 0; i < 4; i++)
	{
		// if(i % 4 == 0)
		// {
		// 	if (i != 0)
		// 	{
		// 		cardTable.insertAdjacentHTML('beforeend','</td></tr>');
		// 	}
		// 	cardTable.insertAdjacentHTML('beforeend','<tr><td>');
		// 	//cardTable.insertAdjacentHTML('beforeend','<!-- mod4: ' + i + ' -->');
		// }
		// //cardTable.insertAdjacentHTML('beforeend','<input type="image" src="images/mock_card.jpg" class = "cards" id = "' + i + '" onclick = "eventListener($(this).attr(\'id\'))"/>');
		// //cardTable.insertAdjacentHTML('beforeend','<!-- test: ' + i + ' -->');
		currentNode.insertAdjacentHTML('beforeend','<input type="image" src="images/mock_card.jpg" class = "cards" id = "' + (i+1) + '" onclick = "eventListener($(this).attr(\'id\'))"/>');
	}



	// console.log("end");
	// cardTable.insertAdjacentHTML('beforeend','</td></tr>');
	// //end html table
	// cardTable.insertAdjacentHTML('beforeend',"</tbody>");
	// cardTable.insertAdjacentHTML('beforeend','</table>');
	
}
function clearTable()
{

    var table = document.getElementById("cardTable");
    console.log(table.id);
    if (table != null)
    {
    	table.remove(); 
    }
    else
    {
    	drawCards();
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