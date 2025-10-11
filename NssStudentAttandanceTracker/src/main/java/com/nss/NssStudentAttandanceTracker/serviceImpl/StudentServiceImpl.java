package com.nss.NssStudentAttandanceTracker.serviceImpl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import com.nss.NssStudentAttandanceTracker.model.Student;
import com.nss.NssStudentAttandanceTracker.repository.StudentRepository;
import com.nss.NssStudentAttandanceTracker.service.StudentService;

import jakarta.transaction.Transactional;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Service
public class StudentServiceImpl implements StudentService {

	@Autowired
	private StudentRepository sr;

	@Value("${attendance.total-days}")
	private int totalDays; // read from properties

	private static final Logger logger = LoggerFactory.getLogger(StudentServiceImpl.class);

	@Override
	public void saveStudentDetails(Student student) {
		student.setAttend("Not Taken");
		student.setDaysofAttend(0);
		student.setAttendancePercentage(0.0);
		sr.save(student);
		logger.info("Saved new student: {}", student.getsName());
	}

	@Override
	public List<Student> viewAllData() {
		return sr.findAll();
	}

	@Override
	@Transactional
	public void updateAttendance(int sId, String attend) {
		LocalDate today = LocalDate.now();
		Optional<Student> opt = sr.findById(sId);
		if (opt.isPresent()) {
			Student s = opt.get();
			if (!today.equals(s.getLastAttendanceDate())) {
				s.setAttend(attend);
				s.setLastAttendanceDate(today);
				if ("Present".equalsIgnoreCase(attend)) {
					s.setDaysofAttend(s.getDaysofAttend() + 1);
				}
				double percentage = (s.getDaysofAttend() * 100.0) / totalDays;
				s.setAttendancePercentage(percentage);
				sr.save(s);
			}
		}
	}

	@Override
	@Transactional
	public void updateAttendanceBulk(List<Student> students) {
		LocalDate today = LocalDate.now();

		for (Student s : students) {
			Optional<Student> opt = sr.findById(s.getsId());
			if (opt.isPresent()) {
				Student dbStudent = opt.get();
				String attend = s.getAttend();

				// Always update (even multiple times a day)
				dbStudent.setAttend(attend);
				dbStudent.setLastAttendanceDate(today);

				// Update logic — only increment if marked Present
				if ("Present".equalsIgnoreCase(attend)) {
					dbStudent.setDaysofAttend(dbStudent.getDaysofAttend() + 1);
				} else if ("Absent".equalsIgnoreCase(attend)) {
					// optionally, decrement days if previously marked Present
					// dbStudent.setDaysofAttend(Math.max(0, dbStudent.getDaysofAttend() - 1));
				}

				double percentage = (dbStudent.getDaysofAttend() * 100.0) / totalDays;
				dbStudent.setAttendancePercentage(percentage);

				sr.save(dbStudent);
			}
		}
	}

}
