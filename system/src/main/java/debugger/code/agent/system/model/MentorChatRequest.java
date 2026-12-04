package debugger.code.agent.system.model;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record MentorChatRequest(
        @NotBlank @Size(max = 120) String sessionId,
        @NotBlank @Size(max = 120) String problemId,
        @Size(max = 12000) String problemText,
        @Size(max = 100000) String currentCode,
        @Size(max = 20000) String errorOutput,
        @NotBlank @Size(max = 4000) String userMessage
) {
}
