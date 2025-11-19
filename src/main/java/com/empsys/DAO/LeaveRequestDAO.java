package com.empsys.DAO;

import com.empsys.model.LeaveRequest;
import java.util.List;

public interface LeaveRequestDAO {
    List<LeaveRequest> getAllLeaveRequests();
    List<LeaveRequest> getPendingLeaveRequests();
    LeaveRequest getLeaveRequestById(Integer id);
    void updateLeaveRequestStatus(Integer id, String status);
    void saveLeaveRequest(LeaveRequest leaveRequest);
}