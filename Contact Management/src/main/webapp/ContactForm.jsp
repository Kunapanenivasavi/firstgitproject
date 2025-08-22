<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Contact</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2>Add New Contact</h2>
    <form action="ContactController" method="post">
        <input type="hidden" name="action" value="add" />

        <div class="form-group">
            <label>First Name</label>
            <input type="text" name="firstName" class="form-control" required />
        </div>
        <div class="form-group">
            <label>Last Name</label>
            <input type="text" name="lastName" class="form-control" required />
        </div>
        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" class="form-control" required />
        </div>
        <div class="form-group">
            <label>Mobile</label>
            <input type="text" name="mobileno" class="form-control" required />
        </div>
         <button type="submit" class="btn btn-primary">Add Contact</button>
        <a href="ContactList.jsp" class="btn btn-secondary">View All</a>
    </form>
</div>
</body>
</html>