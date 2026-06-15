package com.huawei.ict.controller;

import com.huawei.ict.dto.ApiResponse;
import com.huawei.ict.dto.StudentStats;
import com.huawei.ict.entity.*;
import com.huawei.ict.service.*;
import com.huawei.ict.repository.*;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;
import java.time.LocalDate;
import java.util.*;

@RestController
@RequestMapping("/api/student")
public class StudentController {

    private final DashboardService dashboardService;
    private final CourseService courseService;
    private final ExamService examService;
    private final LabService labService;
    private final CompetitionService competitionService;
    private final JobService jobService;
    private final CertificationService certificationService;
    private final NotificationRepository notificationRepository;
    private final LearningRecordRepository learningRecordRepository;
    private final KnowledgePointRepository knowledgePointRepository;
    private final QuestionRecordRepository questionRecordRepository;
    private final CourseRepository courseRepository;
    private final UserCourseRepository userCourseRepository;

    public StudentController(DashboardService dashboardService, CourseService courseService,
                             ExamService examService, LabService labService,
                             CompetitionService competitionService, JobService jobService,
                             CertificationService certificationService,
                             NotificationRepository notificationRepository,
                             LearningRecordRepository learningRecordRepository,
                             KnowledgePointRepository knowledgePointRepository,
                             QuestionRecordRepository questionRecordRepository,
                             CourseRepository courseRepository,
                             UserCourseRepository userCourseRepository) {
        this.dashboardService = dashboardService;
        this.courseService = courseService;
        this.examService = examService;
        this.labService = labService;
        this.competitionService = competitionService;
        this.jobService = jobService;
        this.certificationService = certificationService;
        this.notificationRepository = notificationRepository;
        this.learningRecordRepository = learningRecordRepository;
        this.knowledgePointRepository = knowledgePointRepository;
        this.questionRecordRepository = questionRecordRepository;
        this.courseRepository = courseRepository;
        this.userCourseRepository = userCourseRepository;
    }

    private Long getUserId(Authentication auth) {
        return (Long) auth.getPrincipal();
    }

    @GetMapping("/dashboard")
    public ApiResponse<StudentStats> dashboard(Authentication auth) {
        return ApiResponse.ok(dashboardService.getStudentStats(getUserId(auth)));
    }

    @GetMapping("/dashboard/full")
    public ApiResponse<Map<String, Object>> dashboardFull(Authentication auth) {
        Long uid = getUserId(auth);
        Map<String, Object> result = new HashMap<>();
        result.put("stats", dashboardService.getStudentStats(uid));
        result.put("courses", userCourseRepository.findByUserId(uid));
        result.put("notifications", notificationRepository.findAll());
        return ApiResponse.ok(result);
    }

    @GetMapping("/courses")
    public ApiResponse<?> courses(@RequestParam(required = false) String category) {
        if (category != null) return ApiResponse.ok(courseService.listByCategory(category));
        return ApiResponse.ok(courseService.listCourses());
    }

    @PostMapping("/courses/enroll/{courseId}")
    public ApiResponse<?> enroll(Authentication auth, @PathVariable Long courseId) {
        return ApiResponse.ok("报名成功", courseService.enrollCourse(getUserId(auth), courseId));
    }

    @GetMapping("/courses/my")
    public ApiResponse<?> myCourses(Authentication auth) {
        return ApiResponse.ok(userCourseRepository.findByUserId(getUserId(auth)));
    }

    // ============== Exam System (Student) ==============

    @GetMapping("/exams")
    public ApiResponse<?> exams(@RequestParam(required = false) String category) {
        if (category != null) return ApiResponse.ok(examService.listByCategory(category));
        return ApiResponse.ok(examService.listExams());
    }

    @GetMapping("/exams/{id}")
    public ApiResponse<?> examDetail(@PathVariable Long id) {
        return ApiResponse.ok(examService.getExamById(id));
    }

    @GetMapping("/exams/{id}/questions")
    public ApiResponse<?> examQuestions(@PathVariable Long id) {
        return ApiResponse.ok(examService.getQuestions(id));
    }

    @PostMapping("/exams/{id}/start")
    public ApiResponse<?> startExam(Authentication auth, @PathVariable Long id) {
        try {
            ExamResult result = examService.startExam(id, getUserId(auth));
            return ApiResponse.ok("考试开始", result);
        } catch (RuntimeException e) {
            return ApiResponse.error(e.getMessage());
        }
    }

    @PostMapping("/exams/submit")
    public ApiResponse<?> submitExam(Authentication auth, @RequestBody Map<String, Object> body) {
        try {
            Long resultId = Long.valueOf(body.get("resultId").toString());
            @SuppressWarnings("unchecked")
            List<Map<String, Object>> answers = (List<Map<String, Object>>) body.get("answers");
            ExamResult result = examService.submitExam(resultId, getUserId(auth), answers);
            return ApiResponse.ok("提交成功", result);
        } catch (RuntimeException e) {
            return ApiResponse.error(e.getMessage());
        }
    }

    @PostMapping("/answers/single")
    public ApiResponse<?> submitSingleAnswer(Authentication auth, @RequestBody Map<String, Object> body) {
        Long questionId = Long.valueOf(body.get("questionId").toString());
        String answer = (String) body.get("answer");
        boolean correct = examService.submitSingleAnswer(getUserId(auth), questionId, answer);
        return ApiResponse.ok(correct ? "回答正确" : "回答错误", Collections.singletonMap("correct", correct));
    }

    @PostMapping("/answers")
    public ApiResponse<?> submitAnswer(@RequestBody QuestionRecord record) {
        return ApiResponse.ok(examService.submitAnswer(record));
    }

    @GetMapping("/exam-results")
    public ApiResponse<?> examResults(Authentication auth) {
        return ApiResponse.ok(examService.getUserExamResults(getUserId(auth)));
    }

    @GetMapping("/exam-results/{id}")
    public ApiResponse<?> examResultDetail(Authentication auth, @PathVariable Long id) {
        // Return result with question details
        return ApiResponse.ok(examService.getUserExamResults(getUserId(auth)));
    }

    @GetMapping("/records/stats")
    public ApiResponse<Map<String, Object>> recordsStats(Authentication auth) {
        Long uid = getUserId(auth);
        Map<String, Object> stats = new HashMap<>();
        long correct = questionRecordRepository.countByUserIdAndIsCorrect(uid, true);
        long total = correct + questionRecordRepository.countByUserIdAndIsCorrect(uid, false);
        stats.put("correct", correct);
        stats.put("total", total);
        stats.put("accuracy", total > 0 ? (double)correct/total*100 : 0);
        stats.put("examCount", examService.getUserExamResults(uid).size());
        stats.put("inProgress", examService.countInProgressExams(uid));
        return ApiResponse.ok(stats);
    }

    // ============== Existing Endpoints ==============

    @GetMapping("/labs")
    public ApiResponse<?> labs() { return ApiResponse.ok(labService.listLabs()); }

    @PostMapping("/labs/start/{labId}")
    public ApiResponse<?> startLab(Authentication auth, @PathVariable Long labId) {
        return ApiResponse.ok(labService.startInstance(getUserId(auth), labId));
    }

    @GetMapping("/labs/my")
    public ApiResponse<?> myLabs(Authentication auth) {
        return ApiResponse.ok(labService.getUserInstances(getUserId(auth)));
    }

    @GetMapping("/competitions")
    public ApiResponse<?> competitions() { return ApiResponse.ok(competitionService.listCompetitions()); }

    @PostMapping("/competitions/register/{competitionId}")
    public ApiResponse<?> register(Authentication auth, @PathVariable Long competitionId) {
        try { return ApiResponse.ok("报名成功", competitionService.register(competitionId, getUserId(auth))); }
        catch (RuntimeException e) { return ApiResponse.error(e.getMessage()); }
    }

    @GetMapping("/jobs")
    public ApiResponse<?> jobs() { return ApiResponse.ok(jobService.listJobs()); }

    @PostMapping("/jobs/apply/{jobId}")
    public ApiResponse<?> apply(Authentication auth, @PathVariable Long jobId) {
        return ApiResponse.ok("投递成功", jobService.apply(jobId, getUserId(auth)));
    }

    @GetMapping("/certifications")
    public ApiResponse<?> certifications(Authentication auth) {
        return ApiResponse.ok(certificationService.getUserCertifications(getUserId(auth)));
    }

    @GetMapping("/notifications")
    public ApiResponse<?> notifications() { return ApiResponse.ok(notificationRepository.findAll()); }

    @GetMapping("/learning-records")
    public ApiResponse<?> learningRecords(Authentication auth) {
        LocalDate end = LocalDate.now();
        LocalDate start = end.minusDays(7);
        return ApiResponse.ok(learningRecordRepository.findByUserIdAndDateBetween(getUserId(auth), start, end));
    }

    @GetMapping("/knowledge-points")
    public ApiResponse<?> knowledgePoints(Authentication auth) {
        return ApiResponse.ok(knowledgePointRepository.findByUserId(getUserId(auth)));
    }
}
