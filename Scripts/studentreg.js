/* ===============================
   PASSWORD VALIDATION FUNCTION
================================ */

// Password must contain:
// - Minimum 8 characters
// - One uppercase letter
// - One number
// - One special character
function isValidPassword(password) {
    const passwordRegex = /^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/;
    return passwordRegex.test(password);
}


/* ===============================
   REGISTER FORM VALIDATION
================================ */

registerForm.addEventListener("submit", function (e) {
    e.preventDefault(); // prevent page reload

    const passwordInput = registerForm.querySelector('input[type="password"]');
    const password = passwordInput.value;

    if (!isValidPassword(password)) {
        alert(
            "Password must be at least 8 characters long and include:\n" +
            "- One uppercase letter\n" +
            "- One number\n" +
            "- One special character"
        );
        return;
    }

    alert("Registration successful ✔");
});

