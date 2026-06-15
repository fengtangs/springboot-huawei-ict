package com.huawei.ict.service;

import com.huawei.ict.dto.DashboardStats;
import com.huawei.ict.dto.StudentStats;
import com.huawei.ict.entity.*;
import com.huawei.ict.repository.*;
import org.springframework.stereotype.Service;

@Service
public class DashboardService {

    private final UserRepository userRepository;
    private final CourseRepository courseRepository;
    private final CertificationRepository certificationRepository;
    private final LabInstanceRepository labInstanceRepository;
    private final UserCourseRepository userCourseRepository;
    private final QuestionRecordRepository questionRecordRepository;
    private final LearningRecordRepository learningRecordRepository;

    public DashboardService(UserRepository userRepository, CourseRepository courseRepository,
                            CertificationRepository certificationRepository,
                            LabInstanceRepository labInstanceRepository,
                            UserCourseRepository userCourseRepository,
                            QuestionRecordRepository questionRecordRepository,
                            LearningRecordRepository learningRecordRepository) {
        this.userRepository = userRepository;
        this.courseRepository = courseRepository;
        this.certificationRepository = certificationRepository;
        this.labInstanceRepository = labInstanceRepository;
        this.userCourseRepository = userCourseRepository;
        this.questionRecordRepository = questionRecordRepository;
        this.learningRecordRepository = learningRecordRepository;
    }

    public DashboardStats getAdminStats() {
        DashboardStats stats = new DashboardStats();
        stats.setTotalStudents(userRepository.countByRole(User.Role.STUDENT));
        stats.setTotalCourses(courseRepository.count());
        stats.setTotalCertifications(certificationRepository.countByStatus(Certification.CertStatus.PASSED));
        stats.setTotalLabs(labInstanceRepository.count());
        stats.setOnlineUsers(256);
        stats.setTodayRegistrations(18);
        return stats;
    }

    public StudentStats getStudentStats(Long userId) {
        StudentStats stats = new StudentStats();
        stats.setFocusRate(86.0);
        stats.setAccuracy(72.0);

        long correct = questionRecordRepository.countByUserIdAndIsCorrect(userId, true);
        long total = questionRecordRepository.countByUserIdAndIsCorrect(userId, true)
                   + questionRecordRepository.countByUserIdAndIsCorrect(userId, false);
        if (total > 0) {
            stats.setAccuracy((double) correct / total * 100);
        }

        stats.setTotalHours(128);
        stats.setLevel("HCIA");

        long completed = userCourseRepository.countByUserIdAndStatus(userId, UserCourse.CourseStatus.COMPLETED);
        long enrolled = userCourseRepository.countByUserIdAndStatus(userId, UserCourse.CourseStatus.IN_PROGRESS);
        stats.setCompletedCourses((int) completed);
        stats.setTotalCourses((int) (completed + enrolled));
        stats.setClassRank(12);
        stats.setTotalClassmates(48);
        return stats;
    }
}
