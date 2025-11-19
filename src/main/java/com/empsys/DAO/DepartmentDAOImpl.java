package com.empsys.DAO;

import com.empsys.model.Department;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

@Repository
public class DepartmentDAOImpl implements DepartmentDAO {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }

    @Override
    @Transactional(readOnly = true)
    public List<Department> getAllDepartments() {
        Session session = sessionFactory.getCurrentSession();

        List<String> departmentNames = session.createQuery(
                "SELECT DISTINCT e.department FROM Employee e", String.class).getResultList();

        List<Department> departments = new ArrayList<>();
        int id = 1;
        for (String deptName : departmentNames) {
            Department dept = new Department();
            dept.setId(id++);
            dept.setName(deptName);
            dept.setLocation("Main Office");
            departments.add(dept);
        }

        return departments;
    }
}