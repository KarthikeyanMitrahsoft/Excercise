function findFunction() {
    let userInput = document.getElementById('inputText').value;
    let result=userInput.replaceAll(/\s+/g, ' ').trim();
    const regex = /[^A-Za-z0-9 ]/g;
    let words = result.split(" ");
    document.getElementById('alertMsg').style.color="red"
    if ( result.length == 0) {
        forSuccessMessage("Please enter a sentence");
    }
    else if ((regex.test(userInput))) {
        forSuccessMessage("Special Character(s) not allowed");
    }
    else if(words.length===1){
        forSuccessMessage("Please enter a sentence which has more than one word");
    }
    else {
        let minWord = words[0];
        let maxWord = words[0];
        for(let i=0;i<words.length;i++){
            if(words[i].length>maxWord.length){
                maxWord=words[i];
            }
             if(words[i].length<minWord.length){
                minWord=words[i];
            }
        }
        if(minWord.length===maxWord.length){
            forSuccessMessage("All words are equal in length");
        }
       else{
         document.getElementById('successMsg').style.color="white"
         document.getElementById("successMsg").innerHTML = "Largest String is: " + maxWord + "        Smallest String is:  "+ minWord;
         document.getElementById("alertMsg").innerHTML ="";
       }
    }
} 
 function handleReset(){
     document.getElementById("alertMsg").innerHTML ="";
     forSuccessMessage("");
     document.getElementById('inputText').value="";
}

function  forSuccessMessage(inputValue){
    document.getElementById("alertMsg").innerHTML=inputValue;
    document.getElementById("successMsg").innerHTML = "";
}


