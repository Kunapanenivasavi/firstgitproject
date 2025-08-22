<%@ page import="java.util.*, com.vasavi.dao.ContactDAO, com.vasavi.dto.Contact" %>
<%
    ContactDAO dao = new ContactDAO();
    List<Contact> list = dao.getAllContacts();
%>
<!DOCTYPE html>
<html>
<head>
    <title>All Contacts</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2>All Contacts (View Only)</h2>
    <table class="table table-bordered">
        <thead class="thead-dark">
        <tr>
            <th>ID</th><th>First Name</th><th>Last Name</th><th>Email</th><th>Phone</th>
        </tr>
        </thead>
        <tbody>
        <% for (Contact c : list) { %>
            <tr>
                <td><%= c.getId() %></td>
                <td><%= c.getFirstname() %></td>
                <td><%= c.getLastname() %></td>
                <td><%= c.getEmail() %></td>
                <td><%= c.getMobileno() %></td>
            </tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>