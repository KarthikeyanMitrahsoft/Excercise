var successValue = document.getElementById("successMsg");
var alertValue = document.getElementById("alertMsg");
var inputField = document.getElementById('inputText');
function findAddition(add) {
    var userInput = inputField.value;
    var result = userInput.replaceAll(/\s+/g, '').trim();
    var word = result.replaceAll(/\,+/g, ',').replaceAll(/\.+/g, '.').split(",");
    var wordSpace = [];
    var index = 0;
    for (let i = 0; i < word.length; i++) {
        if (word[i] != "") {
            wordSpace[index++] = word[i];
        }
    }
     var space=wordSpace.filter(isSpace);
    const negativeNumber = /\b-/;
    const speclCharacter = /[^A-Za-z0-9,. \-b]/g
    const letterCharacter = /[a-zA-Z ]/g;
    alertValue.style.color = "red";
    if (result.length == 0) {
        alertFunction("Please enter a number");
    }
    else if (speclCharacter.test(result) || (negativeNumber.test(result))) {
        alertFunction("Special Character(s) not allowed");
    }
    else if ((letterCharacter.test(result))) {
        alertFunction("letter(s) not allowed");
    }
    else if (wordSpace.length === 1) {
        alertFunction("Please enter a more than one number");
    }
    else {
        var sum = 0;
        var multiply = 1;
        let numberArray = [];
        length = space.length;
        for (let i = 0; i < length; i++) {
            numberArray[i] = (Number(space[i]));
            if (add === "add")
                sum += numberArray[i];
            else
                multiply *= numberArray[i];
        }
         if (add == "add"){
            successFunction("result is: ", sum)
        }
        else{
            successFunction("result is: ", multiply)
        }
    }
}
function isSpace(value){
    return value>=0 || value<=0;
}
function handleReset() {
    successFunction();
    alertFunction("")
    inputField.value = "";
}
function alertFunction(alertValidation) {
    alertValue.innerHTML = alertValidation;
    successValue.value = "";
}
function successFunction(successValidation, answer) {
    successValue.value = successValidation + answer;
    alertValue.innerHTML = "";
}
