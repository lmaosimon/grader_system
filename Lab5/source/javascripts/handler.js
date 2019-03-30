




/*
* Model
*/


currentlySelected = [];

function cardHandler(id)
{
	//console.log(typeof(id));

	if (currentlySelected.includes(id))
	{
		currentlySelected.splice(currentlySelected.indexOf(id),1);
		document.getElementById(id).style.borderColor = "black";
	}
	else
	{
		currentlySelected.push(id);
		document.getElementById(id).style.borderColor = "red";

	}
	//console.log (currentlySelected.length);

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
		
		document.getElementById(currentlySelected[0]).style.borderColor = "black";
		document.getElementById(currentlySelected[1]).style.borderColor = "black";
		document.getElementById(currentlySelected[2]).style.borderColor = "black";
		

		//console.log(currentlySelected[0]);
		//console.log(currentlySelected[1]);
		//console.log(currentlySelected[2]);


		//gets card from card id
		var firstCard;
		var secondCard;
		var thirdCard;


		for (i = 0; i < current_cards.length; i++)
		{
			if (current_cards[i][0].id == currentlySelected[0])
			{
				
				firstCard = current_cards[i][0];
			}
			else if (current_cards[i][0].id == currentlySelected[1])
			{
				secondCard = current_cards[i][0];
			}
			else if (current_cards[i][0].id == currentlySelected[2])
			{
				thirdCard = current_cards[i][0];
			}
		}

		alert(currentlySelected[0] + " " + currentlySelected[1] + " " + currentlySelected[2]);
		alert(typeof(firstCard));
		alert(firstCard.id + " " + secondCard.id + " " + thirdCard.id);
		//evalSelected(currentlySelected);
		// alert(currentlySelected[0].isSet(currentlySelected[1],currentlySelected[2]));

		currentlySelected = [];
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
	var tBody = temp;


	
	for (i = 0; i < current_cards.length; i++)
	{
		if (i % 4 == 0)
		{
			element = document.createElement("tr");
			temp  = tBody.appendChild(element);
			currentNode = temp;

			element = document.createElement("td");
			temp  = currentNode.appendChild(element);
			currentNode = temp;
		}
		currentNode.insertAdjacentHTML('beforeend','<input type="image" src="images/' + current_cards[i][0].id + '.jpg" class = "cards" id = "' + current_cards[i][0].id + '" onclick = "eventListener($(this).attr(\'id\'))"/>');
	}



	// console.log("end");
	// cardTable.insertAdjacentHTML('beforeend','</td></tr>');
	// //end html table
	// cardTable.insertAdjacentHTML('beforeend',"</tbody>");
	// cardTable.insertAdjacentHTML('beforeend','</table>');
	
}
function setGameStartView()
{
	var el = document.getElementById('start-btn');
    el.remove();
    el = document.getElementsByTagName('body')[0];
    el.insertAdjacentHTML('beforeend', '<button id = "no-match-btn" onclick = "eventListener($(this).attr(\'id\'))">No Possible Matches</button>');
    updateScore(0);
}
function clearTable()
{
	document.getElementById("tableDiv").innerHTML = "";
}
function updateTime(time)
{
	//todo: implement
}
function updateScore(points)
{
	document.getElementById("score").innerHTML = "Score: " + points;
}