var successValue = document.getElementById("successMsg");
var alertValue = document.getElementById("alertMsg");
var inputValue = document.getElementById('inputText');
var userInput = document.getElementById('inputText');
var positionInput = document.getElementById('positionText')
var elementInput = document.getElementById('elementText')
var result, position, element, inputWord, positionWord, elementWord, wordSpace, index, word;
function declaration() {
    user = document.getElementById('inputText').value;
    position = document.getElementById('positionText').value;
    element = document.getElementById('elementText').value;
    result = user.replaceAll(/\s+/g, '').trim();
    position = position.replaceAll(/\s+/g, '').trim();
    element = element.replaceAll(/\s+/g, '').trim();
    inputWord = result.replaceAll(/\,+/g, ',').split(",");
    word = result.replaceAll(/\,+/g, ',').split(",");
    elementWord = element;
    wordSpace = [];
    index = 0;
}
function findFunction() {
    declaration();
    for (let i = 0; i < word.length; i++) {
        if (word[i] != "") {
            wordSpace[index++] = word[i];
        }
    }
    successValue.value = "";
    alertValue.innerHTML = "";
    const regex = /[^A-Za-z0-9, ]/g;
    const letterCharacter = /[^A-Za-z, ]/g;
    document.getElementById('alertMsg').style.color = "red";
    if (result.length == 0) {
        alertFunction("Please enter a sentence");
        return false;
    }
    else if (wordSpace.length === 1) {
        alertFunction("Please enter a more than one number");
        return false;
    }
    else if (position == 0 || inputWord.length < position) {
        alertFunction("enter position between 1 to " + inputWord.length);
        return false;
    }
    else if (position < 0) {
        alertFunction("enter only positive values");
        return false;
    }
    else if ((regex.test(position)) || (regex.test(elementWord)) || (regex.test(inputWord))) {
        alertFunction("Special Character(s) not allowed");
        return false;
    }
    else if (inputWord.length < position) {
        alertFunction("Enter valid index");
        return false;
    }
    else if (!letterCharacter.test(position)) {
        alertFunction("Enter only Numbers");
        return false;
    }
    else if (letterCharacter.test(inputWord) || (letterCharacter.test(elementWord))) {
        alertFunction("numbers(s) not allowed");
        return false;

    }
    else if (inputWord.length === 1) {
        alertFunction("Please enter a more than two values");
        return false;
    }
    return true
}
function replaceFunction() {
    if (findFunction()) {
        wordSpace[position - 1] = elementWord;
        successValue.value = wordSpace;
        alertValue.innerHTML = "";
    }
}
function handleReset() {
    successFunction();
    alertFunction("")
    successValue.value = "";
    userInput.value = "";
    positionInput.value = "";
    elementInput.value = ""
}
function alertFunction(alertValidation) {
    alertValue.innerHTML = alertValidation;
    successValue.innerHTML = "";
    successValue.value = "";

}
function successFunction(successValidation, answer) {
    successValue.innerHTML = successValidation + answer;
    alertValue.innerHTML = "";
}
