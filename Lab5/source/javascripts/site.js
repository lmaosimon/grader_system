i = 0;

function moo (){
    i++;
    $("#score").html("Score: " + i);
    $("#match-btn").notify("It's a match!",{className:'success', position:"right", autoHideDelay:1500});

    var table = window.getElementById("table");
    console.log(table.id);
    window.removeChild(table);
    
}

function eventListener (id){
	//console.log(id);
	//kept seperate from event listener for testing purposes
    eventHandler(parseInt(id));
}