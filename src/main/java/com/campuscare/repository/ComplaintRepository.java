package com.campuscare.repository;

import com.campuscare.entity.Complaint;
import com.campuscare.entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class ComplaintRepository {

    @PersistenceContext
    private EntityManager entityManager;

    public void save(Complaint complaint) {
        entityManager.persist(complaint);
    }

    public List<Complaint> findByStudent(User student) {
        return entityManager.createQuery(
                "SELECT c FROM Complaint c WHERE c.student = :student ORDER BY c.submittedAt DESC",
                Complaint.class
        ).setParameter("student", student).getResultList();
    }

    public List<Complaint> findAll() {
        return entityManager.createQuery(
                "SELECT c FROM Complaint c ORDER BY c.submittedAt DESC",
                Complaint.class
        ).getResultList();
    }

    public Complaint findById(Long id) {
        return entityManager.find(Complaint.class, id);
    }

    public void update(Complaint complaint) {
        entityManager.merge(complaint);
    }
}
