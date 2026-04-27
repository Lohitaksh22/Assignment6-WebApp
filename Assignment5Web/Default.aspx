<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Assignment5Web._Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Web Application</title>
</head>
<body>
    <form id="form1" runat="server">

        <h1>Our Web Application</h1>

        <p>
            This app allows users to register, login, and access a protected member page.
            It uses XML for storage, hashing for passwords, session for login tracking,
            and includes a web service.
        </p>

        <h2>Navigation</h2>

        <a href="Login.aspx">Login</a><br />
        <a href="Signup.aspx">Signup</a><br />
        <a href="Member.aspx">Member Page</a><br />
        <a href="MyServiceTest.aspx">Web Service Test</a><br />
        <a href="HashTest.aspx">Hash Test</a><br />

        <br />
        <br />

        <h2>Application and Components Summary</h2>

        <table border="1">
            <tr>
                <th>Component</th>
                <th>Description</th>
                <th>Link</th>
            </tr>

            <tr>
                <td>Login Page</td>
                <td>Allows users to login using XML stored accounts</td>
                <td><a href="Login.aspx">Try</a></td>
            </tr>

            <tr>
                <td>Signup Page</td>
                <td>Allows users to register with CAPTCHA verification</td>
                <td><a href="Signup.aspx">Try</a></td>
            </tr>

            <tr>
                <td>Member Page</td>
                <td>Protected page only accessible after login</td>
                <td><a href="Member.aspx">Try</a></td>
            </tr>

            <tr>
                <td>Hash Function</td>
                <td>Hashes password using simple hash function</td>
                <td><a href="HashTest.aspx">Try</a></td>
            </tr>

            <tr>
                <td>Web Service</td>
                <td>Text reversing service</td>
                <td><a href="MyServiceTest.aspx">Try</a></td>
            </tr>

            <tr>
                <td>XML Storage</td>
                <td>Stores user accounts in Member.xml</td>
                <td>Used in Login/Signup</td>
            </tr>

            <tr>
                <td>Session</td>
                <td>Stores logged-in user information</td>
                <td>Used in Member Page</td>
            </tr>
        </table>

    </form>
</body>
</html>
