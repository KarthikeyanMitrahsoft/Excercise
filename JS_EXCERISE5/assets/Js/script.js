var successValue= document.getElementById("successMsg");
var alertValue= document.getElementById("alertMsg");
function findFunction() {
    var userInput = document.getElementById('inputText').value;
    var result = userInput.replaceAll(/\s+/g, '').trim();
    var word = result.replaceAll(/\,+/g, ',').trim().split(",");
    var wordSpace = [];
    var index = 0;
    for (let i = 0; i < word.length; i++) {
        if (word[i] != "") {
            wordSpace[index++] = word[i];
        }
    }
    var valueOne = wordSpace[0];
    var valueTwo = wordSpace[1];
    const regex = /[^A-Za-z0-9-, ]/g;
    const letterCharacter = /[a-zA-Z ]/g;
    document.getElementById('alertMsg').style.color = "red";
    if (result.length == 0) {
        alertFunction("Please enter a sentence");
    }
    else if ((letterCharacter.test(result))) {
        alertFunction("letter(s) not allowed");
    }
    else if (wordSpace.length === 1) {
        alertFunction("Please enter a two numbers");
    }
     else if ((result.length == 0)) {
        alertFunction("Please enter less than twonjnjini values");
    }
    else if ((word.length > 2)) {
        alertFunction("Please enter less than two values");
    }
    else if ((regex.test(result))) {
        alertFunction("Special Character(s) not allowed");
    }
    else {
        var largestNumber = findLargest(valueOne, valueTwo)
        
        if(valueOne==undefined && valueTwo==undefined){
           alertFunction("Please enter a value");
        }
        else if (valueOne === valueTwo ) {
            successFunction("Both numbers are same", "");
        }
        else {
            successFunction("Largest number is: ", largestNumber);
        }         
    }
}
function handleReset() {
    successFunction();
    alertFunction("")
    document.getElementById('inputText').value = "";
}
function alertFunction(alertValidation) {
    alertValue.innerHTML = alertValidation;
    successValue.innerHTML = "";
}
function successFunction(successValidation, answer) {
   successValue.innerHTML = successValidation + answer;
   alertValue.innerHTML = "";
}
function findLargest(valueOne, valueTwo) {
    var first = Number(valueOne)
    var second = Number(valueTwo)
    var lar = 0;
    if (first > second) {
        lar = first;
    }
    else {
        lar = second;
    }
    return lar;
}