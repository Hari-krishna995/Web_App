package com.vcube.utility;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
	static Connection con = null;

	public static Connection getConnections() {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/b767", "root", "root");

		} catch (Exception e) {
			System.out.println(e);
		}
		return con;

	}

}
