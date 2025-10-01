package com.nss.NssStudentAttandanceTracker.serviceImpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.nss.NssStudentAttandanceTracker.model.Student;
import com.nss.NssStudentAttandanceTracker.repository.StudentRepository;
import com.nss.NssStudentAttandanceTracker.service.StudentService;

@Service
public class StudentServiceImpl implements StudentService {
	@Autowired
	StudentRepository sr;

	@Override
	public void saveStudentDetails(Student student) {

		sr.save(student);
	}
@Override
	public List<Student> viewAllData() {

		return sr.findAll();
	}

	@Override
	public List<Student> viewAllData(Student st) {

		return sr.findAll();
	}
//	
//	@Override
//	public List<Student> viewAllData1() {
//		
//		return sr.findAll();
//	}


//	@Override
//	public void updateAttendance(int sId, String attend) {
//		
//		Student student = sr.findById(sId).orElse(null);
//		if (student != null) {
//		    // use your service bean (injected) or repository to act on student
//		    sr.updateAttendance(student.getsId(), attend);
//		    // or sr.save(student) if repository is used directly h
//
//	        student.setAttend(attend);
//
//	        
//	        if ("Present".equalsIgnoreCase(attend)) {
//	            student.setDaysofAttend(student.getDaysOfAttend() + 1);
//	        }
//
//	      
//	        int totalDays = 120;
//	        int attendedDays = 0;
//
//	        if (totalDays > 0) {
//	            // Use double for accuracy
//	            double percentage = ((double) attendedDays / totalDays) * 100;
//	            student.setAttendancePercentage(Math.round(percentage * 100.0) / 100.0); 
//	            // rounded to 2 decimal places
//	        } else {
//	            student.setAttendancePercentage(0.0);
//	        }
//
//	        sr.save(student);
//	    }
//
//	}

}
