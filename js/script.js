let loginSuccess=false;
// let loginSuccess=true;

function validateForm(form) {
    var name = form.name.value;
    var password = form.password.value;

    // Check if the name field is empty
    if (name === "") {
        alert("Name must be filled out");
        form.name.focus();
        return false;
    }

    // Check if the password field is empty
    if (password === "") {
        alert("Password must be filled out");
        form.password.focus();
        return false;
    }

    // Check password length
    if (password.length < 6) {
        alert("Password must be at least 6 characters long");
        form.password.focus();
        return false;
    }
    loginSuccess=!loginSuccess;
    // Validation passed
    return true;
}
const Register = (form) => {
    const name = form.name.value.trim();
    const id = form.id.value.trim();
    const password = form.password.value;
    const checkPassword = form.checkPassword.value;
    const email = form.email.value.trim();
    const age = form.age.value.trim();
    const gender = form.gender.value;
    const collegeAddress = form.collegeAddress.value.trim();
    const branch = form.branch.value;
    const resume = form.resume.value;

    // Check if name is empty
    if (name === "") {
        alert("Please enter your name.");
        form.name.focus();
        return false;
    }

    // Check if ID is empty
    if (id === "") {
        alert("Please enter your ID.");
        form.id.focus();
        return false;
    }

    // Check password and confirm password
    if (password.length < 6) {
        alert("Password must be at least 6 characters long.");
        form.password.focus();
        return false;
    }
    if (password !== checkPassword) {
        alert("Passwords do not match. Please try again.");
        form.checkPassword.focus();
        return false;
    }

    // Check valid email pattern
    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(email)) {
        alert("Please enter a valid email address.");
        form.email.focus();
        return false;
    }

    // Check if age is a number and within range
    if (isNaN(age) || age < 18 || age > 100) {
        alert("Please enter a valid age between 18 and 100.");
        form.age.focus();
        return false;
    }

    // Check if gender is selected (radio buttons)
    if (!document.querySelector('input[name="gender"]:checked')) {
        alert("Please select your gender.");
        return false;
    }

    // Check if college address is entered
    if (collegeAddress === "") {
        alert("Please enter your college address.");
        form.collegeAddress.focus();
        return false;
    }

    // Check if a branch is selected
    if (branch === "na") {
        alert("Please select your branch.");
        form.branch.focus();
        return false;
    }

    // Check if resume file is uploaded and its type
    if (resume === "") {
        alert("Please upload your resume.");
        form.resume.focus();
        return false;
    } else {
        // Get file extension
        const allowedExtensions = /(\.pdf|\.doc|\.docx)$/i;
        if (!allowedExtensions.exec(resume)) {
            alert("Please upload a valid resume file (PDF, DOC, or DOCX).");
            form.resume.focus();
            return false;
        }
    }

    // If all validations pass
    alert("Registration successful!");
    return true;
};


if (loginSuccess) {
    document.querySelector("#user").classList.add("invisible")
} else {
    document.querySelector("#user").classList.remove("invisible") 
}
