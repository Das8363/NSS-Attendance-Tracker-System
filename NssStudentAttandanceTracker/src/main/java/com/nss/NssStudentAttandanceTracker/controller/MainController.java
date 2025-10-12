package com.nss.NssStudentAttandanceTracker.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.nss.NssStudentAttandanceTracker.model.Student;
import com.nss.NssStudentAttandanceTracker.model.StudentListForm;
import com.nss.NssStudentAttandanceTracker.service.StudentService;

import jakarta.servlet.http.HttpSession;

@Controller
public class MainController {

	@Autowired
	private StudentService ss;

	// ================== Home Page ==================
	@GetMapping({ "/", "/home", "/home.jsp" })
	public String showHomePage() {
		return "home";
	}

	// ================== About Page ==================
	@GetMapping({ "/about", "/about.jsp" })
	public String showAboutPage() {
		return "about";
	}

	// ================== Faculty Page ==================
	@GetMapping({ "/faculty", "/faculty.jsp" })
	public String showFacultyPage() {
		return "faculty";
	}

//==============Adminlogin page====================
	@GetMapping("/adminlogin")
	public String showAdminLogin() {
		return "adminlogin";
	}

//=============Details page =====================
	@PostMapping("/adminlogin")
	public String onAdminLogin(@RequestParam String username, @RequestParam String password, HttpSession session,
			Model m) {
		if ("Admin".equals(username) && "Admin".equals(password)) {
			session.setAttribute("adminLoggedIn", true);
			List<Student> list = ss.viewAllData();
			m.addAttribute("data", list);
			return "details";
		} else {
			m.addAttribute("login_fail", "Enter valid details.");
			return "adminlogin";
		}
	}

	// ===============Details page save data in database and then show on
	// UI====================
	@GetMapping("/details")
	public String showAllData(Model m, HttpSession session) {
		if (session.getAttribute("adminLoggedIn") == null) {
			return "redirect:/adminlogin";
		}
		List<Student> list = ss.viewAllData();
		m.addAttribute("data", list);
		return "details";
	}

//	===================After Registration save data on database redirect on Home page ==============

	@RequestMapping("/sign")
	public String saveStudent(@ModelAttribute Student student) {
		ss.saveStudentDetails(student);
		return "home";
	}

	// After logout redirect on adminlogin page==================
	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/adminlogin";
	}

	// Save bulk attendance (Spring MVC can bind list of students directly)

	@PostMapping("/attendance/save")
	public String saveAttendance(@ModelAttribute("form") StudentListForm form, HttpSession session) {
		if (session.getAttribute("adminLoggedIn") == null) {
			return "redirect:/adminlogin";
		}

		List<Student> students = form.getStudents();
		ss.updateAttendanceBulk(students);
		return "redirect:/details";
	}

	@PostMapping("/certificate")
	public String generateCertificate(@RequestParam("studentId") int studentId, Model model, HttpSession session) {
		if (session.getAttribute("adminLoggedIn") == null) {
			return "redirect:/adminlogin";
		}

		// Fetch student by ID for certificate
		List<Student> list = ss.viewAllData();
		model.addAttribute("students", list); // keep dropdown list

		Student selectedStudent = list.stream().filter(s -> s.getsId() == studentId).findFirst().orElse(null);

		if (selectedStudent != null) {
			model.addAttribute("selectedStudent", selectedStudent);
		}

		return "certificate";
	}

	// ================== Certificate Page ==================
	@GetMapping("/certificate")
	public String showCertificatePage(Model model, HttpSession session) {
		if (session.getAttribute("adminLoggedIn") == null) {
			return "redirect:/adminlogin";
		}
		// Get all students for dropdown
		List<Student> list = ss.viewAllData();
		model.addAttribute("students", list);
		return "certificate";
	}

}
