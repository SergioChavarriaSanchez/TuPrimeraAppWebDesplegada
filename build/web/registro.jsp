<%-- 
    Document   : registro
    Created on : 4 oct 2025, 3:28:40?p.m.
    Author     : sergi
--%>

<%@page import="dbHelper.DatabaseHelper"%>
<%@page import="java.sql.*"%>

<%
    String txtName = request.getParameter("txtName");
    double txtPrecio = Double.parseDouble(request.getParameter("txtPrecio"));
    int txtStock = Integer.parseInt(request.getParameter("txtStock"));

    DatabaseHelper db = new DatabaseHelper();

    db.insertarProductos(txtName, txtPrecio, txtStock);

    RequestDispatcher rd = request.getRequestDispatcher("lista.jsp");
    rd.forward(request, response);
%>
