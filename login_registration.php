<?php

session_start();
require_once "config.php";

/* 
for register */

if (isset($_POST['register'])) {

    $first_name = trim($_POST['first_name']);
    $last_name  = trim($_POST['last_name']);
    $email      = trim($_POST['email']);
    $password   = password_hash($_POST['password'], PASSWORD_DEFAULT);
    $role       = $_POST['role'];

    // Check if email already exists
    $checkEmail = $conn->query("SELECT * FROM users WHERE Email='$email'");

    if ($checkEmail->num_rows > 0) {

        $_SESSION['register_error'] = "Email already exists!";
        $_SESSION['active_form'] = "register";

        header("Location: index.php");
        exit();
    }

    // Insert new user
    $sql = "INSERT INTO users (FirstName, LastName, Email, Password, Role)
            VALUES ('$first_name', '$last_name', '$email', '$password', '$role')";

    if ($conn->query($sql)) {

        $_SESSION['active_form'] = "login";

    } else {

        $_SESSION['register_error'] = "Registration failed!";

        $_SESSION['active_form'] = "register";
    }

    header("Location: index.php");
    exit();
}


/* 
   for login
 */

if (isset($_POST['login'])) {

    $email = trim($_POST['email']);
    $password = $_POST['password'];

    $result = $conn->query("SELECT * FROM users WHERE Email='$email'");

    if ($result->num_rows > 0) {

        $user = $result->fetch_assoc();

        if (password_verify($password, $user['Password'])) {

            $_SESSION['firstname'] = $user['FirstName'];
            $_SESSION['lastname']  = $user['LastName'];
            $_SESSION['email']     = $user['Email'];
            $_SESSION['role']      = $user['Role'];

            if ($user['Role'] == "admin") {

                header("Location: admin_page.php");

            } else {

                header("Location: user_page.php");

            }

            exit();
        }
    }

    $_SESSION['login_error'] = "Incorrect email or password!";
    $_SESSION['active_form'] = "login";

    header("Location: index.php");
    exit();
}

?>