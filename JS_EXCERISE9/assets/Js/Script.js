var dateId = document.getElementById("date");
var monthId = document.getElementById("month")
var yearId = document.getElementById("year")
var hourId = document.getElementById("hour")
var minId = document.getElementById("min")
var secId = document.getElementById("sec")
var millisecId = document.getElementById("milisec")
var utcDateId = document.getElementById("utc")
var localDateId = document.getElementById("localDate")
var utcMillisecId = document.getElementById("utcMillisec")
function handleDate() {
   var dateTime = new Date();
   var date = dateTime.getDate();
   var month = dateTime.getMonth() + 1;
   var year = dateTime.getFullYear();
   var hour = dateTime.getHours();
   var min = dateTime.getMinutes();
   var sec = dateTime.getSeconds();
   var milisec = dateTime.getMilliseconds();
   dateId.value = date;
   monthId.value = month;
   yearId.value = year;
   hourId.value = hour;
   minId.value = min;
   secId.value = sec;
   millisecId.value = milisec;
   var timeFormat = hour >= 12 ? "PM" : "AM"
   var utcDate = dateTime.toUTCString();
   var LocalTime = dateTime.toLocaleTimeString();
   var localDate = dateTime.toLocaleDateString();
   utcDateId.innerHTML = utcDate;
   localDateId.innerHTML = localDate + "   " + LocalTime + " " + timeFormat;
   utcMillisecId.innerHTML = Date.now();
}

function handleReset() {
   dateId.value = "";
   monthId.value = "";
   yearId.value = "";
   hourId.value = "";
   minId.value = "";
   secId.value = "";
   millisecId.value = "";
   utcDateId.innerHTML = "0:0"
   localDateId.innerHTML = "0:0"
   utcMillisecId.innerHTML = "0:0"
}