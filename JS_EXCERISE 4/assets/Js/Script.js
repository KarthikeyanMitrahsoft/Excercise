var alertValue=document.getElementById("alertMsg");
var successValue=document.getElementById("successMsg");
function findFunction() {
    var userInput = document.getElementById('inputText').value;
    var result = userInput.replaceAll(/\s+/g, ' ').trim();
    const regex = /[^A-Za-z0-9 ]/g;
    let word = result.split(" ");
    document.getElementById('alertMsg').style.color = "red";
    if (result.length == 0) {
        alertFunction("Please enter a sentence");
    }
    else if ((regex.test(result))) {
        alertFunction("Special Character(s) not allowed");
    }
    else if (result.length == 1) {
        alertFunction("Please enter only one word");
    }
    else {
        var success = "";
        for (let i = result.length - 1; i >= 0; i--) {
            success += result.charAt(i);
        }
        successFunction("Result in the String: ", success);
    }
}
function handleReset() {
    successFunction();
    alertFunction("");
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