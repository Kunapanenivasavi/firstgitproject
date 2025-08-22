package com.vasavi.controller;

import java.io.IOException;

import com.vasavi.dao.ContactDAO;
import com.vasavi.dto.Contact;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ContactController")
public class ContactController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        ContactDAO dao = new ContactDAO();

        try {
            if ("add".equals(action)) {
                // Create new contact
                Contact contact = new Contact();
                contact.setFirstname(request.getParameter("firstName"));
                contact.setLastname(request.getParameter("lastName"));
                contact.setEmail(request.getParameter("email"));
                contact.setMobileno(Long.parseLong(request.getParameter("mobileno")));
                dao.addContact(contact);
                response.sendRedirect("ContactList.jsp");

            } else if ("update".equals(action)) {
                // Update existing contact
                Contact contact = new Contact();
                contact.setId(Integer.parseInt(request.getParameter("id")));
                contact.setFirstname(request.getParameter("firstName"));
                contact.setLastname(request.getParameter("lastName"));
                contact.setEmail(request.getParameter("email"));
                contact.setMobileno(Long.parseLong(request.getParameter("mobileno")));
                dao.updateContact(contact);
                response.sendRedirect("ContactList.jsp");

            } else if ("delete".equals(action)) {
                // Delete contact
                int id = Integer.parseInt(request.getParameter("id"));
                dao.deleteContact(id);
                response.sendRedirect("ContactList.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("An error occurred: " + e.getMessage());
        }
    }
}