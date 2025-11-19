package com.empsys.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import com.empsys.DAO.EmployeeDAO;
import com.empsys.model.Employee;
import org.springframework.beans.factory.annotation.Autowired;
import java.util.List;
import jakarta.servlet.http.HttpSession;
import com.empsys.DAO.LeaveRequestDAO;
import com.empsys.model.LeaveRequest;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.ArrayList;
import java.text.SimpleDateFormat;
import java.util.Date;


@Controller
@RequestMapping("/employee")
public class EmployeePortalController {

    @Autowired
    private EmployeeDAO employeeDAO;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("EMPLOYEE")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        List<Employee> employees = employeeDAO.getAllEmployees();
        Employee currentEmployee = null;

        for (Employee emp : employees) {
            if (email.equals(emp.getEmail())) {
                currentEmployee = emp;
                break;
            }
        }

        if (currentEmployee != null) {
            model.addAttribute("employee", currentEmployee);
        }

        return "employee/dashboard";
    }

    @GetMapping("/profile")
    public String showProfile(HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("EMPLOYEE")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        List<Employee> employees = employeeDAO.getAllEmployees();
        Employee currentEmployee = null;

        for (Employee emp : employees) {
            if (email.equals(emp.getEmail())) {
                currentEmployee = emp;
                break;
            }
        }

        if (currentEmployee != null) {
            model.addAttribute("employee", currentEmployee);
        }

        return "employee/profile";
    }



    @Autowired
    private LeaveRequestDAO leaveRequestDAO;

    @GetMapping("/leaves")
    public String showLeaveRequests(HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("EMPLOYEE")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        List<Employee> employees = employeeDAO.getAllEmployees();
        Employee currentEmployee = null;

        for (Employee emp : employees) {
            if (email.equals(emp.getEmail())) {
                currentEmployee = emp;
                break;
            }
        }

        if (currentEmployee == null) {
            return "redirect:/logout";
        }

        model.addAttribute("employee", currentEmployee);

        List<LeaveRequest> allLeaveRequests = leaveRequestDAO.getAllLeaveRequests();
        List<LeaveRequest> employeeLeaveRequests = new ArrayList<>();

        for (LeaveRequest leave : allLeaveRequests) {
            if (leave.getEmployeeId().equals(currentEmployee.getId())) {
                employeeLeaveRequests.add(leave);
            }
        }

        model.addAttribute("leaveRequests", employeeLeaveRequests);

        return "employee/leaves";
    }

    @GetMapping("/leaves/request")
    public String showLeaveRequestForm(HttpSession session, Model model) {

        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("EMPLOYEE")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        List<Employee> employees = employeeDAO.getAllEmployees();
        Employee currentEmployee = null;

        for (Employee emp : employees) {
            if (email.equals(emp.getEmail())) {
                currentEmployee = emp;
                break;
            }
        }

        if (currentEmployee == null) {
            return "redirect:/logout";
        }

        model.addAttribute("employee", currentEmployee);

        return "employee/requestLeave";
    }

    @PostMapping("/leaves/submit")
    public String submitLeaveRequest(
            @RequestParam("employeeId") Integer employeeId,
            @RequestParam("startDate") String startDateStr,
            @RequestParam("endDate") String endDateStr,
            @RequestParam("leaveType") String leaveType,
            @RequestParam("reason") String reason,
            HttpSession session) {

        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("EMPLOYEE")) {
            return "redirect:/login";
        }

        try {
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
            Date startDate = dateFormat.parse(startDateStr);
            Date endDate = dateFormat.parse(endDateStr);

            LeaveRequest leaveRequest = new LeaveRequest();
            leaveRequest.setEmployeeId(employeeId);
            leaveRequest.setStartDate(startDate);
            leaveRequest.setEndDate(endDate);
            leaveRequest.setLeaveType(leaveType);
            leaveRequest.setReason(reason);
            leaveRequest.setStatus("PENDING");

            leaveRequestDAO.saveLeaveRequest(leaveRequest);

            return "redirect:/employee/leaves";
        } catch (Exception e) {
            return "redirect:/employee/leaves/request?error=invalid_date";
        }
    }
}