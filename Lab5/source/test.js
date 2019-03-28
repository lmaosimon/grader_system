document.getElementById("1").addEventListener("click", buttonPress(1));
       document.getElementById("2").addEventListener("click", buttonPress(2));
       document.getElementById("3").addEventListener("click", buttonPress(3));
       document.getElementById("4").addEventListener("click", buttonPress(4));
       document.getElementById("5").addEventListener("click", buttonPress(5));
       document.getElementById("6").addEventListener("click", buttonPress(6));
       document.getElementById("7").addEventListener("click", buttonPress(7));
       document.getElementById("8").addEventListener("click", buttonPress(8));
       document.getElementById("9").addEventListener("click", buttonPress(9));
       document.getElementById("10").addEventListener("click", buttonPress(10));
       document.getElementById("11").addEventListener("click", buttonPress(11));
       document.getElementById("12").addEventListener("click", buttonPress(12));
       
       buttonPress(button_number)
       {
            document.write("<h1>"+button_number+"</h1>");
       }