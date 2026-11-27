package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.vcube.model.Login;
import com.vcube.model.Student;
import com.vcube.utility.DBConnection;

public class StudentDAO implements StudentDAOInterface {
	Connection con = null;
	String status = "failure";

	@Override
	public String insertStudent(Student s) {
		try {
			con = DBConnection.getConnections();
			PreparedStatement ps = con.prepareStatement("insert into Student value(?,?,?,?)");
			ps.setString(1, s.getFirstname());
			ps.setString(2, s.getLastname());
			ps.setString(3, s.getUsername());
			ps.setString(4, s.getPassword());
			int n = ps.executeUpdate();
			if (n > 0) {
				status = "Succes";

			}
		} catch (Exception e) {
			System.out.println(e);
		}

		return status;
	}

	@Override
	public String SelectStudentByUsername(Login l) {
		try {
			con = DBConnection.getConnections();
			PreparedStatement ps = con.prepareStatement("select * from Student where username=? and password=?");
			ps.setString(1, l.getUsername());
			ps.setString(2, l.getPassword());

			int count = 0;
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				count++;
			}
			if (count > 0)
				status = "Succes";
		} catch (

		Exception e) {
			System.out.println(e);
		}

		return status;
	}
}
