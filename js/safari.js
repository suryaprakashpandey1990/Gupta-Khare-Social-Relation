function IsNumeric(sText){
var ValidChars = "0123456789.";
var IsNumber=true;
var Char;
 for (i = 0; i < sText.length && IsNumber == true; i++) 
  { 
  Char = sText.charAt(i); 
  if (ValidChars.indexOf(Char) == -1) 
	 {
	 IsNumber = false;
	 }
  }
return IsNumber;
}
function emailvalid(val) {
   var reg = /^([A-Za-z0-9_\-\.])+\@([A-Za-z0-9_\-\.])+\.([A-Za-z]{2,4})$/;
    if(reg.test(val) == false) {
     // alert('Invalid Email Address');
      return false;
   }
}
function validateForm1()
{
var message="";
var error=0; 
var name=document.jeep_form.jfld_name.value;
var email=document.jeep_form.jfld_email.value;
var phone=document.jeep_form.jfld_phone.value;
var sdate=document.jeep_form.jfld_date.value;
var c_sdate = new Date(sdate);
var city=document.jeep_form.jfld_city.value;
var name1=document.jeep_form.jfld_name1.value;
var age1=document.jeep_form.jfld_age1.value;
var id1=document.jeep_form.jfld_id1.value;
var comments=document.jeep_form.jfld_comments.value;
var nextdate = new Date();
nextdate.setDate(nextdate.getDate()+2);

if(name=="")
	{
		error=1;
		message=message+"Please Enter Your Name.\n";
	}
if(email=="")
	{
		error=1;
		message=message+"Please Enter Your Email Id.\n";
	}
	else
	{
		if(emailvalid(email)==false)
		{
			error=1;
			message=message+"Please Enter A Valid Email Id.\n";
		}
	}
if(phone=="")
	{
		error=1;
		message=message+"Please Enter Your Contact Number.\n";
	}
if(sdate=="")
	{
		error=1;
		message=message+"Please Enter Your Safari Date.\n";		
	}
	else
	{
		///*
		if(c_sdate <= nextdate)
				{
					error=1;
					message=message+"Safari Date Possible From Next 2 Days Till 90 Days.\n";
				}
		//*/
	}
if(city=="")
	{
		error=1;
		message=message+"Please Enter Your City.\n";
	}
if(comments=="")
	{
		error=1;
		message=message+"Please Provide your Resort/Hotel Stay in Sasan-Gir.\n";
	}
if(name1=="")
	{
		error=1;
		message=message+"Please Enter First Traveler Name.\n";
	}
if(age1=="")
	{
		error=1;
		message=message+"Please Enter First Traveler Age.\n";
	}
	else
	{
		if(IsNumeric(age1)){}
		else
		{
			error=1;
			message=message+"Please Enter First Traveler Valid Age.\n";

		}
	}
if(id1=="")
	{
		error=1;
		message=message+"Please Enter First Traveler ID Proof.\n";
	}
 if(error==1)
   { 	 
	 alert(message);
	 return false;
   }
document.jeep_form.submit();	
}



function validateForm2()
{
var message="";
var error=0; 
var name=document.jeep_form.jfld_name.value;
var email=document.jeep_form.jfld_email.value;
var phone=document.jeep_form.jfld_phone.value;
var sdate=document.jeep_form.jfld_date.value;
var city=document.jeep_form.jfld_city.value;
var permit=document.jeep_form.jfld_permits.value;

if(name=="")
	{
		error=1;
		message=message+"Please Enter Your Name.\n";
	}
if(email=="")
	{
		error=1;
		message=message+"Please Enter Your Email Id.\n";
	}
	else
	{
		if(emailvalid(email)==false)
		{
			error=1;
			message=message+"Please Enter A Valid Email Id.\n";
		}
	}
if(phone=="")
	{
		error=1;
		message=message+"Please Enter Your Contact Number.\n";
	}
if(sdate=="")
	{
		error=1;
		message=message+"Please Enter Your Safari Date.\n";
	}
if(city=="")
	{
		error=1;
		message=message+"Please Enter Your City.\n";
	}
if(permit=="")
	{
		error=1;
		message=message+"Please Enter Your Permit Number(s).\n";
	}
 if(error==1)
   { 	 
	 alert(message);
	 return false;
   }
document.jeep_form.submit();	
}

