package com.empsys.config;

import com.empsys.DAO.EmployeeDAO;
import com.empsys.model.Employee;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private EmployeeDAO employeeDAO;

    @Override
    public void run(String... args) throws Exception {
        if (employeeDAO.getAllEmployees().isEmpty()) {
            System.out.println("Initializing test data...");

            Employee emp1 = new Employee("John", "Doe", "john.doe@example.com", "IT", 75000.0);
            Employee emp2 = new Employee("Jane", "Smith", "jane.smith@example.com", "HR", 65000.0);
            Employee emp3 = new Employee("Michael", "Johnson", "michael.johnson@example.com", "Finance", 85000.0);

            employeeDAO.saveEmployee(emp1);
            employeeDAO.saveEmployee(emp2);
            employeeDAO.saveEmployee(emp3);

            System.out.println("Test data initialized successfully!");
        } else {
            System.out.println("Database already contains employees, skipping data initialization.");
        }
    }
}