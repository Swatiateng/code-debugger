package debugger.code.agent.system.config;

import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "ai")
public record MentorAiProperties(Provider primary, Provider fallback) {
    public record Provider(String url, String key, String model) {
    }
}
