
package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.StudentDAO;
import com.vcube.model.Student;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/StudentController")

public class StudentController extends HttpServlet {

	private static final long serialVersionUID = 1L;

	public StudentController() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		System.out.println("Welcome to Servlets");

		String firstName = request.getParameter("firstName");

		String lastName = request.getParameter("lastName");

		String username = request.getParameter("username");

		String password = request.getParameter("password");

		System.out.println(firstName + ":" + lastName + ":" + username + ":" + password);

		Student s = new Student();

		s.setFirstname(firstName);

		s.setLastname(lastName);

		s.setUsername(username);

		s.setPassword(password);

		System.out.println(s);

		StudentDAO sd = new StudentDAO();
		String status = sd.insertStudent(s);

		if (status.equals("Succes")) {
			RequestDispatcher rd = request.getRequestDispatcher("Login.html");
			rd.forward(request, response);
		} else {
			RequestDispatcher rd = request.getRequestDispatcher("index.html");
			rd.forward(request, response);
		}

	}

}
