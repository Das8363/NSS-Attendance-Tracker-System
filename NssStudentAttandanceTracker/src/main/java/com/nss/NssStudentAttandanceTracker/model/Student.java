package com.nss.NssStudentAttandanceTracker.model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "StudentData")
public class Student {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY) // MySQL AUTO_INCREMENT friendly
	@Column(name = "s_id")
	private Integer sId;

	@Column(name = "s_name")
	private String sName;

	@Column(name = "s_email")
	private String sEmail;

	@Column(name = "s_education")
	private String sEducation;

	@Column(name = "s_mobile_no", unique = true)
	private Long sMobileNo;

	@Column(name = "s_intrest")
	private String sIntrest;

	@Column(name = "s_address")
	private String sAddress;

	@Column(name = "attend")
	private String attend;

	@Column(name = "daysof_attend")
	private Integer daysofAttend = 0;

	@Column(name = "attendance_percentage")
	private Double attendancePercentage = 0.0;

	@Column(name = "last_attendance_date")
	private LocalDate lastAttendanceDate;
	private String sBloodGroup;
	private static final int TOTAL_DAYS = 80;

	// getters / setters

	public Integer getsId() {
		return sId;
	}

	public void setsId(Integer sId) {
		this.sId = sId;
	}

	public String getsName() {
		return sName;
	}

	public void setsName(String sName) {
		this.sName = sName;
	}

	public String getsEmail() {
		return sEmail;
	}

	public void setsEmail(String sEmail) {
		this.sEmail = sEmail;
	}

	public String getsEducation() {
		return sEducation;
	}

	public void setsEducation(String sEducation) {
		this.sEducation = sEducation;
	}

	public Long getsMobileNo() {
		return sMobileNo;
	}

	public void setsMobileNo(Long sMobileNo) {
		this.sMobileNo = sMobileNo;
	}

	public String getsIntrest() {
		return sIntrest;
	}

	public void setsIntrest(String sIntrest) {
		this.sIntrest = sIntrest;
	}

	public String getsAddress() {
		return sAddress;
	}

	public void setsAddress(String sAddress) {
		this.sAddress = sAddress;
	}

	public String getAttend() {
		return attend;
	}

	public void setAttend(String attend) {
		this.attend = attend;
	}

	public Integer getDaysofAttend() {
		return daysofAttend;
	}

	public void setDaysofAttend(Integer daysofAttend) {
		this.daysofAttend = daysofAttend;
	}

	public Double getAttendancePercentage() {
		return attendancePercentage;
	}

	public void setAttendancePercentage(Double attendancePercentage) {
		this.attendancePercentage = attendancePercentage;
	}

	public LocalDate getLastAttendanceDate() {
		return lastAttendanceDate;
	}

	public void setLastAttendanceDate(LocalDate lastAttendanceDate) {
		this.lastAttendanceDate = lastAttendanceDate;
	}

	public int getTotalDays() {
		return TOTAL_DAYS;
	}

	public String getsBloodGroup() {
		return sBloodGroup;
	}

	public void setsBloodGroup(String sBloodGroup) {
		this.sBloodGroup = sBloodGroup;
	}

}
