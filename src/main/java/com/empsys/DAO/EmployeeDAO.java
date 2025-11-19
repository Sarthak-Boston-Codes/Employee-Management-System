package com.empsys.DAO;

import com.empsys.model.Employee;
import java.util.List;

public interface EmployeeDAO {

    void saveEmployee(Employee employee);

    List<Employee> getAllEmployees();

    Employee getEmployeeById(Integer id);

    void updateEmployee(Employee employee);

    void deleteEmployee(Integer id);
}