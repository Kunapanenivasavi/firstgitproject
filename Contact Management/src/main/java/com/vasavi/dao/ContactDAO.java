package com.vasavi.dao;

import java.sql.*;
import java.util.*;
import com.vasavi.dto.Contact;

public class ContactDAO {
    private Connection connect() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/contactmanagement", "root", "root");
    }

    public void addContact(Contact c) throws Exception {
        Connection con = connect();
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO contact (firstname, lastname, email, mobileno) VALUES (?, ?, ?, ?)"
        );
        ps.setString(1, c.getFirstname());
        ps.setString(2, c.getLastname());
        ps.setString(3, c.getEmail());
        ps.setLong(4, c.getMobileno());
        ps.executeUpdate();
    }

    public List<Contact> getAllContacts() throws Exception {
        List<Contact> list = new ArrayList<>();
        Connection con = connect();
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM contact");
        while (rs.next()) {
            Contact c = new Contact();
            c.setId(rs.getInt("id"));
            c.setFirstname(rs.getString("firstname"));
            c.setLastname(rs.getString("lastname"));
            c.setEmail(rs.getString("email"));
            c.setMobileno(rs.getLong("mobileno"));
            list.add(c);
        }
        return list;
    }

    public void deleteContact(int id) throws Exception {
        Connection con = connect();
        PreparedStatement ps = con.prepareStatement("DELETE FROM contact WHERE id=?");
        ps.setInt(1, id);
        ps.executeUpdate();
    }

    public Contact getContactById(int id) throws Exception {
        Connection con = connect();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM contact WHERE id=?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            Contact c = new Contact();
            c.setId(rs.getInt("id"));
            c.setFirstname(rs.getString("firstname"));
            c.setLastname(rs.getString("lastname"));
            c.setEmail(rs.getString("email"));
            c.setMobileno(rs.getLong("mobileno"));
            return c;
        }
        return null;
    }

    public void updateContact(Contact c) throws Exception {
        Connection con = connect();
        PreparedStatement ps = con.prepareStatement(
            "UPDATE contact SET firstname=?, lastname=?, email=?, mobileno=? WHERE id=?"
        );
        ps.setString(1, c.getFirstname());
        ps.setString(2, c.getLastname());
        ps.setString(3, c.getEmail());
        ps.setLong(4, c.getMobileno());
        ps.setInt(5, c.getId());
        ps.executeUpdate();
    }
}