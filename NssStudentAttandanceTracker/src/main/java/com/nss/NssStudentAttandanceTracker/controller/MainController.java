package com.nss.NssStudentAttandanceTracker.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.nss.NssStudentAttandanceTracker.model.Student;
import com.nss.NssStudentAttandanceTracker.service.StudentService;

import jakarta.servlet.http.HttpSession;

@Controller
public class MainController {
	@Autowired
	StudentService ss;

	@RequestMapping("/")
    public String preHome() {
        return "home";
    }

    @RequestMapping("/about")
    public String preAbout() {
        return "about";
    }

    @RequestMapping("/faculty")
    public String preFaculty() {
        return "faculty";
    }

    @RequestMapping("/sign")
    public String saveStudent(@ModelAttribute Student student) {
        ss.saveStudentDetails(student);
        return "home"; 
    }

    @RequestMapping("/adminlogin")
    public String onAdminLogin(@RequestParam String username, 
                               @RequestParam String password, Model m) {
        if (username.equals("Admin") && password.equals("Admin")) {
            List<Student> list = ss.viewAllData();
            m.addAttribute("data", list);
            return "details";
        } else {
            m.addAttribute("login_fail", "Enter valid details.");
            return "adminlogin"; 
        }
    }

//	@RequestMapping("/details")
//	public String AllData(@ModelAttribute Student ss, Model m) {
//		List<Student> list = ss.viewAllData();
//		m.addAttribute("data", list);
//		return "details";
//	}
//
//	@RequestMapping("/attendance")
//	public String attendanceData(@ModelAttribute Student st, Model m) {
//		List<Student> list = ss.viewAllData();
//		m.addAttribute("data", list);
//		return "attendance";
//
//	}
//
//	@RequestMapping("/updateAttendance")
//	public String updateAttendance(@RequestParam int sId, @RequestParam String attend) {
//		ss.updateAttendance(sId, attend); // Service will update DB
//		return "redirect:/attendance"; // Refresh attendance page
//	}
//
}
