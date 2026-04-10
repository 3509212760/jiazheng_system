package org.example.springboot.websocket;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.websocket.*;
import jakarta.websocket.server.PathParam;
import jakarta.websocket.server.ServerEndpoint;
import org.example.springboot.service.ChatService;
import org.example.springboot.util.SpringContextUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@ServerEndpoint("/websocket/chat/{userId}")
@Component
public class ChatWebSocketServer {
    private static final Logger LOGGER = LoggerFactory.getLogger(ChatWebSocketServer.class);
    
    private static final Map<Long, Session> sessionMap = new ConcurrentHashMap<>();
    private static final ObjectMapper objectMapper = new ObjectMapper();
    
    private ChatService chatService;
    private Long userId;

    @OnOpen
    public void onOpen(Session session, @PathParam("userId") Long userId) {
        LOGGER.info("连接中");
        try {
            this.chatService = SpringContextUtil.getBean(ChatService.class);
            this.userId = userId;
            
            // 如果已存在连接，先关闭旧连接
            Session oldSession = sessionMap.get(userId);
            if (oldSession != null && oldSession.isOpen()) {
                try {
                    oldSession.close();
                } catch (IOException e) {
                    LOGGER.error("关闭旧的WebSocket连接失败: ", e);
                }
            }
            
            sessionMap.put(userId, session);
            LOGGER.info("新的WebSocket连接建立: userId={}", userId);
        } catch (Exception e) {
            LOGGER.error("WebSocket连接建立失败: ", e);
            try {
                session.close();
            } catch (IOException ex) {
                LOGGER.error("关闭失败的WebSocket连接时发生错误: ", ex);
            }
        }
    }

    @OnClose
    public void onClose() {
        if (userId != null) {
            sessionMap.remove(userId);
            LOGGER.info("WebSocket连接关闭: userId={}", userId);
        }
    }

    @OnMessage
    public void onMessage(String message) {
        if (userId == null || chatService == null) {
            LOGGER.error("WebSocket会话未正确初始化");
            return;
        }
        
        try {
            chatService.handleMessage(message, userId);
        } catch (Exception e) {
            LOGGER.error("处理WebSocket消息失败: ", e);
            try {
                // 发送错误消息给客户端
                Session session = sessionMap.get(userId);
                if (session != null && session.isOpen()) {
                    Map<String, String> errorResponse = new HashMap<>();
                    errorResponse.put("error", "消息处理失败: " + e.getMessage());
                    session.getBasicRemote().sendText(objectMapper.writeValueAsString(errorResponse));
                }
            } catch (IOException ex) {
                LOGGER.error("发送错误消息失败: ", ex);
            }
        }
    }

    @OnError
    public void onError(Session session, Throwable error) {
        LOGGER.error("WebSocket发生错误: userId=" + userId, error);
        try {
            if (session.isOpen()) {
                session.close();
            }
        } catch (IOException e) {
            LOGGER.error("关闭错误的WebSocket连接时发生错误: ", e);
        }
    }

    // 发送消息给指定用户
    public static void sendMessage(Long userId, String message) {
        Session session = sessionMap.get(userId);
        if (session != null && session.isOpen()) {
            try {
                session.getBasicRemote().sendText(message);
            } catch (IOException e) {
                LOGGER.error("发送WebSocket消息失败: userId=" + userId, e);
                try {
                    session.close();
                } catch (IOException ex) {
                    LOGGER.error("关闭失败的WebSocket连接时发生错误: ", ex);
                }
                sessionMap.remove(userId);
            }
        } else {
            LOGGER.warn("用户WebSocket连接不可用: userId={}", userId);
        }
    }
} 