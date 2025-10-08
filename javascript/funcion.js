
function myFunction() {

        var x = document.getElementById("myTopnav");
        if (x.className === "row topnav") {
            x.className += " responsive";
        } else {
            x.className = "row topnav";
        }
}
