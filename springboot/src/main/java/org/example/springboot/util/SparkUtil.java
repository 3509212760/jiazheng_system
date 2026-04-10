package org.example.springboot.util;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import org.example.springboot.config.SparkConfig;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

@Component
public class SparkUtil {
    private static final Logger LOGGER = LoggerFactory.getLogger(SparkUtil.class);
    private static final ObjectMapper objectMapper = new ObjectMapper();

    @Autowired
    private SparkConfig sparkConfig;

    @Autowired
    private RestTemplate restTemplate;

    public String chat(String content) {
        try {
            LOGGER.info("正在调用讯飞星火API，用户问题: {}", content);
            
            // 构建请求头
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            // 使用apiPassword作为Bearer令牌
            headers.set("Authorization", "Bearer " + sparkConfig.getApiPassword());
            
            // 构建请求体
            ObjectNode requestBody = objectMapper.createObjectNode();
            requestBody.put("model", sparkConfig.getModel());
            requestBody.put("user", "user_" + System.currentTimeMillis());
            
            // 添加消息
            ArrayNode messages = requestBody.putArray("messages");
            ObjectNode message = messages.addObject();
            message.put("role", "user");
            message.put("content", content);
            
            // 设置参数
            requestBody.put("temperature", 0.7);
            requestBody.put("top_k", 4);
            requestBody.put("stream", false);
            requestBody.put("max_tokens", 1024);
            
            LOGGER.info("请求体: {}", requestBody.toString());
            HttpEntity<String> requestEntity = new HttpEntity<>(requestBody.toString(), headers);
            
            // 发送请求
            ResponseEntity<String> responseEntity = restTemplate.postForEntity(
                    sparkConfig.getApiUrl(),
                    requestEntity,
                    String.class
            );
            
            // 解析响应
            JsonNode responseBody = objectMapper.readTree(responseEntity.getBody());
            LOGGER.info("完整响应: {}", responseBody.toString());
            String result = responseBody.path("choices").path(0).path("message").path("content").asText();
            
            LOGGER.info("讯飞星火API响应: {}", result);
            return result;
        } catch (Exception e) {
            LOGGER.error("调用讯飞星火API失败：{}", e.getMessage(), e);
            throw new RuntimeException("调用讯飞星火API失败", e);
        }
    }
} 