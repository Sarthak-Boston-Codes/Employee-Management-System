package com.empsys.DAO;

import com.empsys.model.Employee;
import org.springframework.transaction.annotation.Transactional;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class EmployeeDAOImpl implements EmployeeDAO {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }

    @Override
    @Transactional
    public void saveEmployee(Employee employee) {
        getCurrentSession().persist(employee);
    }

    @Override
    @Transactional
    public List<Employee> getAllEmployees() {
        return getCurrentSession().createQuery("FROM Employee", Employee.class).getResultList();
    }

    @Override
    @Transactional
    public Employee getEmployeeById(Integer id) {
        return getCurrentSession().get(Employee.class, id);
    }

    @Override
    @Transactional
    public void updateEmployee(Employee employee) {
        getCurrentSession().merge(employee);
    }

    @Override
    @Transactional
    public void deleteEmployee(Integer id) {
        Employee employee = getEmployeeById(id);
        if (employee != null) {
            getCurrentSession().remove(employee);
        }
    }
}