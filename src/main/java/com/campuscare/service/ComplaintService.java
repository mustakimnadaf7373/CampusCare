package com.campuscare.service;

import com.campuscare.entity.Complaint;
import com.campuscare.entity.User;
import com.campuscare.repository.ComplaintRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ComplaintService {

    @Autowired
    private ComplaintRepository complaintRepository;

    public void submitComplaint(Complaint complaint, User student) {
        complaint.setStudent(student);
        complaint.setStatus("PENDING");
        complaintRepository.save(complaint);
    }

    public List<Complaint> getStudentComplaints(User student) {
        return complaintRepository.findByStudent(student);
    }

    public List<Complaint> getAllComplaints() {
        return complaintRepository.findAll();
    }

    public void updateStatus(Long complaintId, String status) {
        Complaint complaint = complaintRepository.findById(complaintId);

        if (complaint != null &&
                ("PENDING".equals(status) ||
                        "IN_PROGRESS".equals(status) ||
                        "RESOLVED".equals(status))) {

            complaint.setStatus(status);
            complaintRepository.update(complaint);
        }
    }
}
