package com.vcube.dao;

import com.vcube.model.Login;
import com.vcube.model.Student;

public interface StudentDAOInterface {
	public String insertStudent(Student s);
	public String SelectStudentByUsername(Login l);

}
