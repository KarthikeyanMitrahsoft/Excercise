let checkName = document.getElementsByName("techName");
function check(check) {
  for(let i=0;i<checkName.length;i++){
    if(check=="check"){
      checkName[i].checked=true;
    }
    else if(check=="unCheck"){
      checkName[i].checked=false;
    }
    else{
      if(checkName[i].checked==true){
        checkName[i].checked=false;
      }
      else{
        checkName[i].checked=true;
      }
    }
  }
}