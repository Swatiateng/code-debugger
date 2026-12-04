package debugger.code.agent.system.repository;

import debugger.code.agent.system.entity.MentorMessage;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface MentorMessageRepository extends JpaRepository<MentorMessage, Long> {
    List<MentorMessage> findTop8BySessionIdAndProblemIdOrderByIdDesc(String sessionId, String problemId);

    List<MentorMessage> findBySessionIdAndProblemIdOrderByIdAsc(String sessionId, String problemId);
}
