package com.nss.NssStudentAttandanceTracker.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.nss.NssStudentAttandanceTracker.model.Student;

public interface StudentRepository extends JpaRepository<Student, Integer> {

//	Optional<Student> findBySId(int sId);
//
//	void updateAttendance(int getsId, String attend);
	

}
