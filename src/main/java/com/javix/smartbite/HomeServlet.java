package com.javix.smartbite;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html>");
        out.println("<head><title>SmartBite</title></head>");
        out.println("<body>");
        out.println("<h1>Welcome to SmartBite</h1>");
        out.println("<h3>Campus Food Delivery System</h3>");
        out.println("<p>Developed by Team Javix</p>");
        out.println("</body>");
        out.println("</html>");
    }
}