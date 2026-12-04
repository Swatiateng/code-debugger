package debugger.code.agent.system.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import org.hibernate.annotations.CreationTimestamp;

import java.time.LocalDateTime;

@Entity
@Table(name = "mentor_messages", indexes = {
        @Index(name = "idx_session_problem", columnList = "session_id, problem_id")
})
public class MentorMessage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "session_id", nullable = false, length = 120)
    private String sessionId;

    @Column(name = "problem_id", nullable = false, length = 120)
    private String problemId;

    @Column(nullable = false, length = 20)
    private String role;

    @Column(columnDefinition = "TEXT", nullable = false)
    private String content;

    @Column(name = "code_snapshot", columnDefinition = "TEXT")
    private String codeSnapshot;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    protected MentorMessage() {
    }

    public MentorMessage(String sessionId, String problemId, String role, String content, String codeSnapshot) {
        this.sessionId = sessionId;
        this.problemId = problemId;
        this.role = role;
        this.content = content;
        this.codeSnapshot = codeSnapshot;
    }

    public Long getId() {
        return id;
    }

    public String getSessionId() {
        return sessionId;
    }

    public String getProblemId() {
        return problemId;
    }

    public String getRole() {
        return role;
    }

    public String getContent() {
        return content;
    }

    public String getCodeSnapshot() {
        return codeSnapshot;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
}
