function loadFile(){
    new_game = false;
    const load_file = document.getElementById('load-file-field').files[0];
    const reader = new FileReader();
    reader.onload = function(){
        load_data = JSON.parse(reader.result);
        init();
    }
    reader.readAsText(load_file);
}


function saveFile(){
    const save_data = {score: point_counter, load_deck: deck, load_hand: current_cards, times:each_time};
    const save_blob = new Blob([JSON.stringify(save_data)], {type: "application/json"});
    downloadFile(save_blob,"moo.json")
}

function downloadFile(save_blob,filename){
    const url = window.URL.createObjectURL(save_blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = filename;
    a.click();
    a.remove();
    document.addEventListener("focus", w=>{window.URL.revokeObjectURL(save_blob)});
}