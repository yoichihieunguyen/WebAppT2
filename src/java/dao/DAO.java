package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DAO {
	public static Connection con;

	public DAO() {
		if(con == null){
			String dbUrl = "jdbc:mysql://localhost:3306/thu2?autoReconnect=true&useSSL=false";
			String dbClass = "com.mysql.cj.jdbc.Driver";

			try {
				Class.forName(dbClass);
				con = DriverManager.getConnection(dbUrl, "root", "12345678");
				System.out.println("Kết nối CSDL thành công");
			} catch (Exception e) {
				System.out.println("Kết nối CSDL thất bại");
				e.printStackTrace();
			}
		}
	}
} 