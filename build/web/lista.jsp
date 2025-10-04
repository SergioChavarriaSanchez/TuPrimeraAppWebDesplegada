<%-- 
    Document   : lista
    Created on : 4 oct 2025, 3:29:08 p.m.
    Author     : sergi
--%>

<%@page import="dbHelper.DatabaseHelper"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <style>
        body {
            text-align: center;
            font-family: sans-serif;
            background: radial-gradient(circle, darkred 50%, black 100%);
        }

        h1 {
            color: white;
            margin-top: 120px;
            text-align: center;
        }

        p {
            color: white;
        }

        
        table {
            border-collapse: collapse; 
            margin: 50px auto;         
            width: 60%;                
            font-size: 16px;           
            color: white;              
        }

        th, td {
            border: 1px solid white;   
            padding: 8px;             
            text-align: center;        
        }

    </style>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lista de productos</title>
    </head>
    <body>
        <h1>Lista de productos</h1>
        <table>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Precio</th>
                <th>Stock</th>
            </tr>
            <%
                DatabaseHelper db = new DatabaseHelper();
                ResultSet rs = db.listarProductos();
                while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id")%></td>
                <td><%= rs.getString("nombre")%></td>
                <td><%= rs.getDouble("precio")%></td>
                <td><%= rs.getInt("stock")%></td>
            </tr>
            <% }
            rs.close();%>
        </table>
    </body>
</html>
