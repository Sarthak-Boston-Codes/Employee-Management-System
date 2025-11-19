package com.empsys.controller;

import com.empsys.DAO.DepartmentDAO;
import com.empsys.DAO.EmployeeDAO;
import com.empsys.model.Department;
import com.empsys.model.Employee;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import org.springframework.web.bind.annotation.PathVariable;
import java.util.List;
import com.empsys.DAO.LeaveRequestDAO;
import com.empsys.model.LeaveRequest;
import java.util.HashMap;
import java.util.Map;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private EmployeeDAO employeeDAO;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        List<Employee> employees = employeeDAO.getAllEmployees();
        model.addAttribute("totalEmployees", employees.size());
        model.addAttribute("totalDepartments", 3);
        model.addAttribute("pendingLeaves", 2);

        return "admin/dashboard";
    }

    @GetMapping("/employees")
    public String listEmployees(Model model, HttpSession session) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        List<Employee> employees = employeeDAO.getAllEmployees();
        model.addAttribute("employees", employees);

        return "admin/employees";
    }

    @GetMapping("/employees/add")
    public String showAddEmployeeForm(HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        return "admin/addEmployee";
    }

    @PostMapping("/employees/add")
    public String addEmployee(
            @RequestParam("firstName") String firstName,
            @RequestParam("lastName") String lastName,
            @RequestParam("email") String email,
            @RequestParam("department") String department,
            @RequestParam("salary") Double salary,
            @RequestParam("password") String password,
            HttpSession session) {

        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        Employee employee = new Employee(firstName, lastName, email, department, salary);
        employee.setPassword(password);

        employeeDAO.saveEmployee(employee);

        return "redirect:/admin/employees";
    }



    @GetMapping("/employees/edit/{id}")
    public String showEditEmployeeForm(@PathVariable("id") Integer id, HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        Employee employee = employeeDAO.getEmployeeById(id);
        model.addAttribute("employee", employee);

        return "admin/editEmployee";
    }


    @PostMapping("/employees/update")
    public String updateEmployee(
            @RequestParam("id") Integer id,
            @RequestParam("firstName") String firstName,
            @RequestParam("lastName") String lastName,
            @RequestParam("email") String email,
            @RequestParam("department") String department,
            @RequestParam("salary") Double salary,
            HttpSession session) {

        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        Employee employee = employeeDAO.getEmployeeById(id);

        employee.setFirstName(firstName);
        employee.setLastName(lastName);
        employee.setEmail(email);
        employee.setDepartment(department);
        employee.setSalary(salary);

        employeeDAO.updateEmployee(employee);

        return "redirect:/admin/employees";
    }

    @GetMapping("/employees/delete/{id}")
    public String deleteEmployee(@PathVariable("id") Integer id, HttpSession session) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        employeeDAO.deleteEmployee(id);

        return "redirect:/admin/employees";
    }

    @GetMapping("/employees/search")
    public String searchEmployees(@RequestParam("keyword") String keyword, Model model, HttpSession session) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);


        List<Employee> allEmployees = employeeDAO.getAllEmployees();
        List<Employee> filteredEmployees = new ArrayList<>();

        for (Employee emp : allEmployees) {
            if (emp.getFirstName().toLowerCase().contains(keyword.toLowerCase()) ||
                    emp.getLastName().toLowerCase().contains(keyword.toLowerCase()) ||
                    emp.getDepartment().toLowerCase().contains(keyword.toLowerCase())) {
                filteredEmployees.add(emp);
            }
        }

        model.addAttribute("employees", filteredEmployees);
        model.addAttribute("keyword", keyword);

        return "admin/employees";
    }


    @Autowired
    private DepartmentDAO departmentDAO;

    @GetMapping("/departments")
    public String listDepartments(Model model, HttpSession session) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        List<Department> departments = departmentDAO.getAllDepartments();
        model.addAttribute("departments", departments);

        return "admin/departments";
    }


    @Autowired
    private LeaveRequestDAO leaveRequestDAO;

    @GetMapping("/leaves")
    public String listLeaveRequests(Model model, HttpSession session) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        List<LeaveRequest> leaveRequests = leaveRequestDAO.getAllLeaveRequests();
        model.addAttribute("leaveRequests", leaveRequests);

        Map<Integer, String> employeeNames = new HashMap<>();
        for (LeaveRequest leave : leaveRequests) {
            Employee employee = employeeDAO.getEmployeeById(leave.getEmployeeId());
            if (employee != null) {
                employeeNames.put(leave.getEmployeeId(),
                        employee.getFirstName() + " " + employee.getLastName());
            }
        }
        model.addAttribute("employeeNames", employeeNames);

        return "admin/leaves";
    }


    @GetMapping("/leaves/approve/{id}")
    public String approveLeaveRequest(@PathVariable("id") Integer id, HttpSession session) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        leaveRequestDAO.updateLeaveRequestStatus(id, "APPROVED");

        return "redirect:/admin/leaves";
    }

    @GetMapping("/leaves/reject/{id}")
    public String rejectLeaveRequest(@PathVariable("id") Integer id, HttpSession session) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        leaveRequestDAO.updateLeaveRequestStatus(id, "REJECTED");

        return "redirect:/admin/leaves";
    }


    @GetMapping("/reports")
    public String showReports(Model model, HttpSession session) {
        if (session.getAttribute("userRole") == null ||
                !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        String email = (String) session.getAttribute("userEmail");
        model.addAttribute("email", email);

        List<Employee> employees = employeeDAO.getAllEmployees();
        model.addAttribute("employees", employees);

        Map<String, Integer> departmentCounts = new HashMap<>();
        for (Employee emp : employees) {
            String dept = emp.getDepartment();
            departmentCounts.put(dept, departmentCounts.getOrDefault(dept, 0) + 1);
        }
        model.addAttribute("departmentCounts", departmentCounts);

        List<LeaveRequest> leaveRequests = leaveRequestDAO.getAllLeaveRequests();

        Map<String, Integer> departmentLeaveCount = new HashMap<>();

        for (LeaveRequest leave : leaveRequests) {
            if ("APPROVED".equals(leave.getStatus())) {
                Employee emp = employeeDAO.getEmployeeById(leave.getEmployeeId());
                if (emp != null) {
                    String dept = emp.getDepartment();
                    departmentLeaveCount.put(dept, departmentLeaveCount.getOrDefault(dept, 0) + 1);
                }
            }
        }
        model.addAttribute("departmentLeaveCount", departmentLeaveCount);

        return "admin/reports";
    }

}