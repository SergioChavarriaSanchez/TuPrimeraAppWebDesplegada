
package dbHelper;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;


public class DatabaseHelper {
    Connection conn;

    public DatabaseHelper() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost/tienda", "root", "admin$1234");
        } catch (ClassNotFoundException ex) {
            throw new RuntimeException("Class not found", ex);
        } catch (SQLException ex) {
            throw new RuntimeException("SQL Exception", ex);
        }        
    }

    public void Close() throws SQLException {
        try {
            conn.close();
        } catch (SQLException ex) {
            throw ex;
        }
    }
    
    //Método para listar todos los productos con un SELECT simple
    public ResultSet listarProductos() {
        try {
            Statement stmt = conn.createStatement();
            return stmt.executeQuery("SELECT * FROM productos;");
        } catch (SQLException ex) {
            throw new RuntimeException("Error al listar productos", ex);
        }
    }
    
    //Metodo para insertar con preparedStatement
    public void insertarProductos(String txtName, double txtPrecio, int txtStock) throws SQLException {
        String insert = "INSERT INTO productos(nombre, precio, stock) VALUES (?, ?, ?)";
        try {
            PreparedStatement ps = conn.prepareStatement(insert);
            ps.setString(1, txtName);
            ps.setDouble(2, txtPrecio);
            ps.setInt(3, txtStock);
            ps.executeUpdate();
        } catch (SQLException ex) {
            throw new RuntimeException("Error al insertar productos", ex);
        }

    }
    
    
}

