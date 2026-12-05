package com.campuscare.repository;

import com.campuscare.entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
@Transactional
public class UserRepository {
    public User findByStudentId(String studentId) {
        try {
            return entityManager.createQuery(
                            "SELECT u FROM User u WHERE u.studentId = :studentId",
                            User.class
                    )
                    .setParameter("studentId", studentId)
                    .getSingleResult();

        } catch (jakarta.persistence.NoResultException e) {
            return null;
        }
    }
    @PersistenceContext
    private EntityManager entityManager;

    public void save(User user) {
        entityManager.persist(user);
    }

    public User findByEmail(String email) {
        try {
            return entityManager.createQuery(
                            "SELECT u FROM User u WHERE u.email = :email",
                            User.class
                    ).setParameter("email", email)
                    .getSingleResult();

        } catch (Exception e) {
            return null;
        }
    }

    public User findById(Long id) {
        return entityManager.find(User.class, id);
    }
}
