package com.nss.NssStudentAttandanceTracker.service;

import java.util.List;
import com.nss.NssStudentAttandanceTracker.model.Student;

public interface StudentService {
	void saveStudentDetails(Student student);

	List<Student> viewAllData();

	void updateAttendance(int sId, String attend);

	void updateAttendanceBulk(List<Student> students);

}
