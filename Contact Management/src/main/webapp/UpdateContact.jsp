<%@ page import="com.vasavi.dao.ContactDAO, com.vasavi.dto.Contact, java.util.*" %>
<%
    String idParam = request.getParameter("id");
    Contact contactToEdit = null;

    if (idParam != null && !idParam.isEmpty()) {
        try {
            int id = Integer.parseInt(idParam);
            contactToEdit = new ContactDAO().getContactById(id);
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error loading contact for edit: " + e.getMessage() + "</p>");
        }
    }

    List<Contact> contactList = new ContactDAO().getAllContacts();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Update/Delete Contact</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2>Update/Delete Contact</h2>

    <%
        if (contactToEdit != null) {
    %>
    <!-- Edit Mode -->
    <form action="ContactController" method="post" class="mb-4">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%= contactToEdit.getId() %>">

        <div class="form-group">
            <label>First Name:</label>
            <input type="text" name="firstName" value="<%= contactToEdit.getFirstname() %>" class="form-control" required />
        </div>
        <div class="form-group">
            <label>Last Name:</label>
            <input type="text" name="lastName" value="<%= contactToEdit.getLastname() %>" class="form-control" required />
        </div>
        <div class="form-group">
            <label>Email:</label>
            <input type="email" name="email" value="<%= contactToEdit.getEmail() %>" class="form-control" required />
        </div>
        <div class="form-group">
            <label>Mobile No:</label>
            <input type="text" name="mobileno" value="<%= contactToEdit.getMobileno() %>" class="form-control" required />
        </div>
        <button type="submit" class="btn btn-primary">Update</button>
        <a href="UpdateContact.jsp" class="btn btn-secondary">Cancel</a>
    </form>
    <%
        }
    %>

    <!-- Contact List -->
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>ID</th><th>First Name</th><th>Last Name</th><th>Email</th><th>Phone</th><th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                for (Contact c : contactList) {
            %>
            <tr>
                <td><%= c.getId() %></td>
                <td><%= c.getFirstname() %></td>
                <td><%= c.getLastname() %></td>
                <td><%= c.getEmail() %></td>
                <td><%= c.getMobileno() %></td>
                <td>
                    <a href="UpdateContact.jsp?id=<%= c.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                    <form action="ContactController" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="delete" />
                        <input type="hidden" name="id" value="<%= c.getId() %>" />
                        <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure?')">Delete</button>
                    </form>
                </td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</div>
</body>
</html>