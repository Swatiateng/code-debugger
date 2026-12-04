CREATE TABLE mentor_messages (
    id BIGINT NOT NULL AUTO_INCREMENT,
    session_id VARCHAR(120) NOT NULL,
    problem_id VARCHAR(120) NOT NULL,
    role VARCHAR(20) NOT NULL,
    content TEXT NOT NULL,
    code_snapshot TEXT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    INDEX idx_session_problem (session_id, problem_id)
);
