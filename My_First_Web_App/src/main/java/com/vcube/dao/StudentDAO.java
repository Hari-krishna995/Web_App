package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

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

}
