i = 0;

function moo (){
    i++;
    $("#score").html("Score: " + i);
    $("#match-btn").notify("It's a match!",{className:'success', position:"right", autoHideDelay:1500});
    
    var table = document.getElementById("table1");
    console.log(table.id);
    document.removeChild(table);
    
}

function eventListener (id){
	//console.log(id);
	//kept seperate from event listener for testing purposes
    eventHandler(parseInt(id));
}