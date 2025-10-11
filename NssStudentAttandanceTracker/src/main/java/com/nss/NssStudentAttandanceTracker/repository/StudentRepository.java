package com.nss.NssStudentAttandanceTracker.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.nss.NssStudentAttandanceTracker.model.Student;

public interface StudentRepository extends JpaRepository<Student, Integer> {
}
