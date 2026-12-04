package debugger.code.agent.system.controller;

import debugger.code.agent.system.entity.MentorMessage;
import debugger.code.agent.system.model.MentorChatRequest;
import debugger.code.agent.system.model.MentorChatResponse;
import debugger.code.agent.system.repository.MentorMessageRepository;
import debugger.code.agent.system.service.MentorService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/mentor")
@CrossOrigin(origins = "*")
public class MentorController {

    private final MentorService mentorService;
    private final MentorMessageRepository messageRepository;

    public MentorController(MentorService mentorService, MentorMessageRepository messageRepository) {
        this.mentorService = mentorService;
        this.messageRepository = messageRepository;
    }

    @PostMapping("/chat")
    public ResponseEntity<MentorChatResponse> chat(@Valid @RequestBody MentorChatRequest request) {
        return ResponseEntity.ok(mentorService.chat(request));
    }

    @GetMapping("/history/{sessionId}/{problemId}")
    public ResponseEntity<List<MentorMessage>> history(
            @PathVariable String sessionId,
            @PathVariable String problemId
    ) {
        return ResponseEntity.ok(messageRepository
                .findBySessionIdAndProblemIdOrderByIdAsc(sessionId, problemId));
    }

    @GetMapping("/health")
    public ResponseEntity<Map<String, String>> health() {
        messageRepository.count();
        Map<String, String> status = new HashMap<>();
        status.put("status", "UP");
        status.put("database", "Aiven MySQL");
        return ResponseEntity.ok(status);
    }
}
