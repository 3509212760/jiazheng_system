package org.example.springboot.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Configuration;

@Data
@Configuration
@EnableConfigurationProperties
@ConfigurationProperties(prefix = "spark")
public class SparkConfig {
    private String appId;
    private String apiKey;
    private String apiSecret;
    private String apiUrl;
    private String model;
    private String apiPassword;
}