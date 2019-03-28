i = 0;

function moo (){
    i++;
    $("#score").html("Score: " + i);
    $("#match-btn").notify("It's a match!",{className:'success', position:"right", autoHideDelay:1500});
}

function eventListener (id){
	console.log(id);
	alert("test");
    document.getElementById("score").innerHTML = "Score: " + id;
   }
