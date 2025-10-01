package com.nss.NssStudentAttandanceTracker.model;



import java.util.List;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

//@Setter
//@Getter
//@AllArgsConstructor
//@NoArgsConstructor
@Entity
public class Student {
	@Id
	@GeneratedValue(strategy = GenerationType.TABLE)
	private int sId;
	private String sName;
	private String sEmail;
	private String sEducation;
	private long sMobileNo;
	private String sIntrest;
	private String sAddress;
	private String attend;
	private int daysofAttend;
	private double attendancePercentage;
	
	


	
	public int getDaysofAttend() {
		return daysofAttend;
	}

	public void setDaysofAttend(int daysofAttend) {
		this.daysofAttend = daysofAttend;
	}

	public double getAttendancePercentage() {
		return attendancePercentage;
	}

	public void setAttendancePercentage(double attendancePercentage) {
		this.attendancePercentage = attendancePercentage;
	}

	public String getAttend() {
		return attend;
	}

	public void setAttend(String attend) {
		this.attend = attend;
	}

	public int getDaysOfAttend() {
		return daysofAttend;
	}



	public int getsId() {
		return sId;
	}

	public void setsId(int sId) {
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

	public long getsMobileNo() {
		return sMobileNo;
	}

	public void setsMobileNo(long sMobileNo) {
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

}
