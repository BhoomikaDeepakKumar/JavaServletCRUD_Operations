/**
 * 
 */function validate() {
    let email = document.forms[0].email.value;
    let password = document.forms[0].password.value;

    if (!email.includes("@")) {
        alert("Invalid Email");
        return false;
    }

    if (password.length < 6) {
        alert("Password must be 6+ characters");
        return false;
    }
    return true;
}