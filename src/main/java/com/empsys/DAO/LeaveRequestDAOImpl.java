package com.empsys.DAO;

import com.empsys.model.LeaveRequest;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public class LeaveRequestDAOImpl implements LeaveRequestDAO {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }

    @Override
    @Transactional(readOnly = true)
    public List<LeaveRequest> getAllLeaveRequests() {
        return getCurrentSession().createQuery("FROM LeaveRequest", LeaveRequest.class).getResultList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<LeaveRequest> getPendingLeaveRequests() {
        return getCurrentSession()
                .createQuery("FROM LeaveRequest WHERE status = 'PENDING'", LeaveRequest.class)
                .getResultList();
    }

    @Override
    @Transactional(readOnly = true)
    public LeaveRequest getLeaveRequestById(Integer id) {
        return getCurrentSession().get(LeaveRequest.class, id);
    }

    @Override
    @Transactional
    public void updateLeaveRequestStatus(Integer id, String status) {
        LeaveRequest leaveRequest = getLeaveRequestById(id);
        if (leaveRequest != null) {
            leaveRequest.setStatus(status);
            getCurrentSession().merge(leaveRequest);
        }
    }

    @Override
    @Transactional
    public void saveLeaveRequest(LeaveRequest leaveRequest) {
        getCurrentSession().persist(leaveRequest);
    }
}