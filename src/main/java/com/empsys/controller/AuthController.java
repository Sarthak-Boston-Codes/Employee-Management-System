package com.empsys.controller;

import com.empsys.DAO.EmployeeDAO;
import com.empsys.model.Employee;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;

import java.util.List;

@Controller
public class AuthController {

    private static final String ADMIN_EMAIL = "admin@company.com";
    private static final String ADMIN_PASSWORD = "admin123";
    private static final String EMPLOYEE_EMAIL = "employee@company.com";
    private static final String EMPLOYEE_PASSWORD = "employee123";

    @GetMapping("/login")
    public String showLoginForm() {
        return "login";
    }

    @Autowired
    private EmployeeDAO employeeDAO;

    @PostMapping("/login")
    public String processLogin(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        if (email.equals(ADMIN_EMAIL) && password.equals(ADMIN_PASSWORD)) {
            session.setAttribute("userRole", "ADMIN");
            session.setAttribute("userEmail", email);
            return "redirect:/admin/dashboard";
        }

        List<Employee> employees = employeeDAO.getAllEmployees();
        for (Employee emp : employees) {
            if (email.equals(emp.getEmail()) && password.equals(emp.getPassword())) {
                session.setAttribute("userRole", "EMPLOYEE");
                session.setAttribute("userEmail", email);
                return "redirect:/employee/dashboard";
            }
        }

        model.addAttribute("error", "Invalid email or password");
        return "login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }


    @GetMapping("/admin/signup")
    public String showAdminSignupForm() {
        return "adminSignup";
    }

    @PostMapping("/admin/signup")
    public String processAdminSignup(
            @RequestParam("organizationName") String orgName,
            @RequestParam("adminName") String adminName,
            @RequestParam("companyName") String companyName,
            @RequestParam("numberOfEmployees") int numEmployees,
            @RequestParam("location") String location,
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {


        session.setAttribute("userRole", "ADMIN");
        session.setAttribute("userEmail", email);
        session.setAttribute("orgName", orgName);
        session.setAttribute("companyName", companyName);

        return "redirect:/admin/dashboard";
    }
}