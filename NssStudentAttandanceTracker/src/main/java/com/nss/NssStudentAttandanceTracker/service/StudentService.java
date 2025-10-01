package com.nss.NssStudentAttandanceTracker.service;

import java.util.List;

import com.nss.NssStudentAttandanceTracker.model.Student;

public interface StudentService {

	public void saveStudentDetails(Student student);

	public List<Student> viewAllData();

	List<Student> AllData(Student st);

	List<Student> viewAllData(Student st);
	
		


}
