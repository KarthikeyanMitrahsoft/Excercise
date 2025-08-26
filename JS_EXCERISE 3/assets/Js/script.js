var alertValue=document.getElementById("alertMsg");
var successValue=document.getElementById("successMsg");
function findFunction() {
    var userInput = document.getElementById('inputText').value;
    var result = userInput.replaceAll(/\s+/g, ' ').trim();
    const regex = /[^A-Za-z0-9 ]/g;
    const numberRegex = /[^A-za-z]/g;
    document.getElementById('alertMsg').style.color = "red";
    if (result.length == 0) {
        alertFunction("Please enter a sentence");
    }
    else if (numberRegex.test(result)) {
        alertFunction("Number(s) not allowed");
    }
    else if ((regex.test(result))) {
        alertFunction("Special Character(s) not allowed");
    }
    else if (result.length === 1) {
        alertFunction("Please enter more than one charcter");
    }
    else {
        var lowerVowels = result.toLowerCase();
        if(lowerVowels.charAt(0).includes(lowerVowels.charAt(lowerVowels.length-1))){
           successFunction("both the characters are same");
        }
        else{
            successFunction("both the characters are not same","");
        }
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
function successFunction(successValidation){
     successValue.innerHTML = successValidation;
     dalertValue.innerHTML = "";  
}