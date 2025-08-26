function findFunction() {
    var userInput = document.getElementById('inputText').value;
    var result = userInput.replaceAll(/\s+/g, ' ').trim();
    const regex = /[^A-Za-z0-9 ]/g;
    const numberRegex = /[^A-za-z]/g;
    let word = result.split(" ");
    document.getElementById('alertMsg').style.color = "red";
    if (result.length == 0) {
        alertFunction("Please enter a sentence");
    }
    else if (word.length > 1) {
        alertFunction("Please enter only one word");
    }
    else if ((regex.test(result))) {
        alertFunction("Special Character(s) not allowed");
    }
    else if (numberRegex.test(result)) {
        alertFunction("Number(s) not allowed");
    }
    else {
        const uniqueVowels = new Set();
        var lowerVowels = result.toLowerCase();
        const vowels = ["a", "e", "i", "o", "u", "A", "E", "I", "O", "U"];
        for (let i = 0; i < lowerVowels.length; i++) {
            if (lowerVowels.charAt(i)=='a'  || lowerVowels.charAt(i)=='e' || lowerVowels.charAt(i)=='i' ||
        lowerVowels.charAt(i)=='o' || lowerVowels.charAt(i)=='u' || lowerVowels.charAt(i)=='A'|| lowerVowels.charAt(i)=='E' || lowerVowels.charAt(i)=='I' || lowerVowels.charAt(i)=='O' || lowerVowels.charAt(i)=='u') {
                uniqueVowels.add(lowerVowels.charAt(i));
            }
        }
        if (uniqueVowels.size === 0) {
           successFunction("There is no vowel in the String ","");
        }
        else {
            successFunction("Unqiue vowels in the Strings are: ", Array.from(uniqueVowels));
        }
    }
}
function handleReset() {
    successFunction();
    alertFunction("")
    document.getElementById('inputText').value = "";
}
function alertFunction(alertValidation) {
    document.getElementById("alertMsg").innerHTML = alertValidation;
    document.getElementById("successMsg").innerHTML = "";
}
function successFunction(successValidation,answer){
     document.getElementById("successMsg").innerHTML = successValidation+answer;
     document.getElementById("alertMsg").innerHTML = "";
}