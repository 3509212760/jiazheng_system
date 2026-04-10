package org.example.springboot.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.annotation.Resource;
import org.example.springboot.entity.ChatMessage;
import org.example.springboot.entity.ChatSession;
import org.example.springboot.entity.ServiceStaff;
import org.example.springboot.entity.User;
import org.example.springboot.exception.ServiceException;
import org.example.springboot.mapper.ChatMessageMapper;
import org.example.springboot.mapper.ChatSessionMapper;
import org.example.springboot.mapper.ServiceStaffMapper;
import org.example.springboot.mapper.UserMapper;
import org.example.springboot.websocket.ChatWebSocketServer;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class ChatService {
    private static final Logger LOGGER = LoggerFactory.getLogger(ChatService.class);

    @Resource
    private ChatMessageMapper messageMapper;

    @Resource
    private ChatSessionMapper sessionMapper;

    @Resource
    private UserMapper userMapper;

    @Resource
    private ServiceStaffMapper staffMapper;
    
    @Resource
    private ObjectMapper objectMapper;

    /**
     * 获取聊天记录
     */
    public Page<ChatMessage> getChatMessages(Long pageNum, Integer pageSize, String content) {
        LambdaQueryWrapper<ChatMessage> queryWrapper = new LambdaQueryWrapper<>();
        
        // 如果有搜索内容,添加内容搜索条件
        if (StringUtils.hasText(content)) {
            queryWrapper.like(ChatMessage::getContent, content);
        }
        
        queryWrapper.orderByDesc(ChatMessage::getCreateTime);
        Page<ChatMessage> page = messageMapper.selectPage(new Page<>(pageNum, pageSize), queryWrapper);
        
        // 填充用户信息
        for (ChatMessage message : page.getRecords()) {
            // 填充发送者信息
            User sender = userMapper.selectById(message.getSenderId());
            message.setSender(sender);
            
            // 填充接收者信息
            User receiver = userMapper.selectById(message.getReceiverId());
            message.setReceiver(receiver);
        }
        
        return page;
    }
    
    /**
     * 获取聊天会话列表
     */
    public Page<ChatSession> getChatSessions(Long userId, Integer pageNum, Integer pageSize) {
        User user = userMapper.selectById(userId);
        if (user == null) {
            throw new ServiceException("用户不存在");
        }
        
        LambdaQueryWrapper<ChatSession> queryWrapper = new LambdaQueryWrapper<>();
        
        if ("STAFF".equals(user.getRoleCode())) {
            // 如果是服务人员，查找服务人员ID
            ServiceStaff staff = staffMapper.selectOne(
                new LambdaQueryWrapper<ServiceStaff>()
                    .eq(ServiceStaff::getUserId, userId)
            );
            
            if (staff != null) {
                queryWrapper.eq(ChatSession::getStaffId, staff.getId());
            } else {
                // 如果找不到服务人员记录，直接返回空结果
                return new Page<>(pageNum, pageSize);
            }
        } else {
            // 普通用户直接查询
            queryWrapper.eq(ChatSession::getUserId, userId);
        }
        
        queryWrapper.orderByDesc(ChatSession::getUpdateTime);
        Page<ChatSession> page = sessionMapper.selectPage(new Page<>(pageNum, pageSize), queryWrapper);
        
        // 填充用户和服务人员信息
        for (ChatSession session : page.getRecords()) {
            session.setUser(userMapper.selectById(session.getUserId()));
            ServiceStaff staff = staffMapper.selectById(session.getStaffId());
            if (staff != null) {
                staff.setUser(userMapper.selectById(staff.getUserId()));
                session.setStaff(staff);
            }
        }
        
        return page;
    }

    /**
     * 标记消息为已读
     */
    @Transactional(rollbackFor = Exception.class)
    public void markMessagesAsRead(Long sessionId, Long userId) {
        // 更新消息状态
        ChatMessage updateMessage = new ChatMessage();
        updateMessage.setReadStatus(1);
        
        messageMapper.update(updateMessage, new LambdaQueryWrapper<ChatMessage>()
            .eq(ChatMessage::getSessionId, sessionId)
            .eq(ChatMessage::getReceiverId, userId)
            .eq(ChatMessage::getReadStatus, 0));

        // 重置会话未读数
        ChatSession session = sessionMapper.selectById(sessionId);
        if (session != null) {
            // 只有当查看者是消息的接收者时才重置未读数
            if ((userId.equals(session.getUserId()) && !userId.equals(session.getLastSenderId())) || 
                (isStaffUser(userId, session.getStaffId()) && !isStaffUser(session.getLastSenderId(), session.getStaffId()))) {
                session.setUnreadCount(0);
            }
            sessionMapper.updateById(session);
        }
    }

    /**
     * 判断用户是否是服务人员
     */
    private boolean isStaffUser(Long userId, Long staffId) {
        ServiceStaff staff = staffMapper.selectById(staffId);
        LOGGER.info("staff，{}",staff);
        return staff != null && userId==staff.getUserId();
    }

    /**
     * 创建聊天会话
     */
    @Transactional(rollbackFor = Exception.class)
    public ChatSession createSession(Long userId, Long staffId) {
        // 检查用户和服务人员是否存在
        User user = userMapper.selectById(userId);
        if (user == null) {
            throw new ServiceException("用户不存在");
        }

        ServiceStaff staff = staffMapper.selectOne(new LambdaQueryWrapper<ServiceStaff>().eq(ServiceStaff::getUserId, staffId));
        if (staff == null) {
            throw new ServiceException("服务人员不存在:"+staffId);
        }

        // 检查是否已存在会话
        LambdaQueryWrapper<ChatSession> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(ChatSession::getUserId, userId)
            .eq(ChatSession::getStaffId, staffId);
        
        ChatSession existingSession = sessionMapper.selectOne(queryWrapper);
        if (existingSession != null) {
            // 填充用户和服务人员信息
            existingSession.setUser(user);
            staff.setUser(userMapper.selectById(staff.getUserId()));
            existingSession.setStaff(staff);
            return existingSession;
        }
        
        // 创建新会话
        ChatSession session = new ChatSession();
        session.setUserId(userId);
        session.setStaffId(staffId);
        session.setUnreadCount(0);
        session.setCreateTime(LocalDateTime.now());
        session.setUpdateTime(LocalDateTime.now());
        
        if (sessionMapper.insert(session) <= 0) {
            throw new ServiceException("创建会话失败");
        }
        
        // 填充用户和服务人员信息
        session.setUser(user);
        staff.setUser(userMapper.selectById(staff.getUserId()));
        session.setStaff(staff);
        
        return session;
    }
    
    /**
     * 发送消息
     */
    @Transactional(rollbackFor = Exception.class)
    public ChatMessage sendMessage(Long senderId, Long receiverId, String content) throws Exception {
        // 获取或创建会话
        ChatSession session = getOrCreateSession(senderId, receiverId);

        // 创建消息记录
        ChatMessage message = new ChatMessage();
        message.setSessionId(session.getId());
        message.setSenderId(senderId);
        message.setReceiverId(receiverId);
        message.setContent(content);
        message.setReadStatus(0);  // 初始状态为未读
        message.setMessageType(1);

        // 保存消息
        if (messageMapper.insert(message) <= 0) {
            throw new ServiceException("保存消息失败");
        }

        // 更新会话信息
        session.setLastMessage(content);
        
        // 只有当接收者查看会话时才增加未读数
        // 如果发送者是用户，则增加服务人员的未读数；如果发送者是服务人员，则增加用户的未读数
        if (senderId.equals(session.getUserId())) {
            // 用户发送消息，增加服务人员的未读数
            session.setUnreadCount(session.getUnreadCount() + 1);
        } else if (senderId.equals(session.getStaffId()) || isStaffUser(senderId, session.getStaffId())) {
            // 服务人员发送消息，增加用户的未读数
            session.setUnreadCount(session.getUnreadCount() + 1);
        }
        
        session.setLastSenderId(senderId);
        session.setLastMessageTime(LocalDateTime.now());
        session.setUpdateTime(LocalDateTime.now());
        sessionMapper.updateById(session);

        return message;
    }

    /**
     * 获取或创建会话
     */
    @Transactional(rollbackFor = Exception.class)
    public ChatSession getOrCreateSession(Long senderId, Long receiverId) {
        // 确定用户ID和服务人员ID
        Long userId;
        Long staffId;
        
        // 查询发送者和接收者的角色信息
        User sender = userMapper.selectById(senderId);
        User receiver = userMapper.selectById(receiverId);
        
        if (sender == null || receiver == null) {
            throw new ServiceException("用户不存在");
        }
        
        // 根据角色确定谁是用户谁是服务人员
        if ("STAFF".equals(sender.getRoleCode())) {
            // 查找发送者的服务人员ID
            ServiceStaff senderStaff = staffMapper.selectOne(
                new LambdaQueryWrapper<ServiceStaff>()
                    .eq(ServiceStaff::getUserId, senderId)
            );
            
            if (senderStaff != null) {
                staffId = senderStaff.getId();
                userId = receiverId;
            } else {
                throw new ServiceException("服务人员信息不存在");
            }
        } else if ("STAFF".equals(receiver.getRoleCode())) {
            // 查找接收者的服务人员ID
            ServiceStaff receiverStaff = staffMapper.selectOne(
                new LambdaQueryWrapper<ServiceStaff>()
                    .eq(ServiceStaff::getUserId, receiverId)
            );
            
            if (receiverStaff != null) {
                staffId = receiverStaff.getId();
                userId = senderId;
            } else {
                throw new ServiceException("服务人员信息不存在");
            }
        } else {
            throw new ServiceException("无法确定会话类型，至少需要一方是服务人员");
        }

        // 查询是否已存在会话
        LambdaQueryWrapper<ChatSession> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(ChatSession::getUserId, userId)
            .eq(ChatSession::getStaffId, staffId);

        ChatSession session = sessionMapper.selectOne(queryWrapper);
        if (session != null) {
            return session;
        }

        // 创建新会话
        session = new ChatSession();
        session.setUserId(userId);
        session.setStaffId(staffId);
        session.setUnreadCount(0);
        
        if (sessionMapper.insert(session) <= 0) {
            throw new ServiceException("创建会话失败");
        }
        
        return session;
    }

    /**
     * 处理WebSocket消息
     */
    @Transactional(rollbackFor = Exception.class)
    public void handleMessage(String messageContent, Long senderId) throws Exception {
        Map<String, Object> messageMap = objectMapper.readValue(messageContent, Map.class);
        Long receiverId = Long.valueOf(messageMap.get("receiverId").toString());
        String content = messageMap.get("content").toString();
        
        LOGGER.info("处理WebSocket消息: senderId={}, receiverId={}, content={}", senderId, receiverId, content);
        
        // 验证发送者和接收者
        User sender = userMapper.selectById(senderId);
        User receiver = userMapper.selectById(receiverId);
        
        if (sender == null || receiver == null) {
            throw new ServiceException("发送者或接收者不存在");
        }
        
        // 调用发送消息方法
        ChatMessage message = sendMessage(senderId, receiverId, content);
        
        // 构建响应消息
        Map<String, Object> response = new HashMap<>();
        response.put("id", message.getId());
        response.put("sessionId", message.getSessionId());
        response.put("senderId", senderId);
        response.put("receiverId", receiverId);
        response.put("content", content);
        response.put("createTime", message.getCreateTime());
        response.put("readStatus", message.getReadStatus());
        response.put("messageType", message.getMessageType());
        
        // 发送给接收者
        ChatWebSocketServer.sendMessage(receiverId, objectMapper.writeValueAsString(response));
        // 同时发送给发送者，用于更新自己的消息状态
        ChatWebSocketServer.sendMessage(senderId, objectMapper.writeValueAsString(response));
    }

    /**
     * 删除单条聊天消息
     */
    @Transactional(rollbackFor = Exception.class)
    public void deleteMessage(Long messageId) {
        ChatMessage message = messageMapper.selectById(messageId);
        if (message == null) {
            throw new ServiceException("消息不存在");
        }
        
        messageMapper.deleteById(messageId);
        LOGGER.info("删除聊天消息成功: messageId={}", messageId);
    }

    /**
     * 清空会话的所有聊天记录
     */
    @Transactional(rollbackFor = Exception.class)
    public void clearSessionMessages(Long sessionId) {
        ChatSession session = sessionMapper.selectById(sessionId);
        if (session == null) {
            throw new ServiceException("会话不存在");
        }
        
        // 逻辑删除该会话下的所有消息
        LambdaQueryWrapper<ChatMessage> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(ChatMessage::getSessionId, sessionId);
        messageMapper.delete(queryWrapper);
        
        // 更新会话信息
        session.setLastMessage("");
        session.setUnreadCount(0);
        sessionMapper.updateById(session);
        
        LOGGER.info("清空会话聊天记录成功: sessionId={}", sessionId);
    }

    /**
     * 删除聊天会话
     */
    @Transactional(rollbackFor = Exception.class)
    public void deleteSession(Long sessionId) {
        ChatSession session = sessionMapper.selectById(sessionId);
        if (session == null) {
            throw new ServiceException("会话不存在");
        }
        
        // 先删除会话下的所有消息
        clearSessionMessages(sessionId);
        
        // 再删除会话
        sessionMapper.deleteById(sessionId);
        
        LOGGER.info("删除聊天会话成功: sessionId={}", sessionId);
    }

    /**
     * 获取用户未读消息总数
     */
    public int getUnreadMessageCount(Long userId) {
        User user = userMapper.selectById(userId);
        if (user == null) {
            throw new ServiceException("用户不存在");
        }
        
        LambdaQueryWrapper<ChatSession> queryWrapper = new LambdaQueryWrapper<>();
        
        if ("STAFF".equals(user.getRoleCode())) {
            // 如果是服务人员，查找服务人员ID
            ServiceStaff staff = staffMapper.selectOne(
                new LambdaQueryWrapper<ServiceStaff>()
                    .eq(ServiceStaff::getUserId, userId)
            );
            
            if (staff != null) {
                queryWrapper.eq(ChatSession::getStaffId, staff.getId());
                // 只统计最后发送者不是自己的会话
                queryWrapper.ne(ChatSession::getLastSenderId, userId);
            } else {
                return 0;
            }
        } else {
            // 普通用户直接查询
            queryWrapper.eq(ChatSession::getUserId, userId);
            // 只统计最后发送者不是自己的会话
            queryWrapper.ne(ChatSession::getLastSenderId, userId);
        }
        
        // 统计未读消息总数
        return sessionMapper.selectList(queryWrapper)
            .stream()
            .mapToInt(ChatSession::getUnreadCount)
            .sum();
    }

    /**
     * 获取聊天记录(针对特定会话)
     */
    public Page<ChatMessage> getChatMessages(Long sessionId, Integer pageNum, Integer pageSize) {
        LambdaQueryWrapper<ChatMessage> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(ChatMessage::getSessionId, sessionId)
                .orderByAsc(ChatMessage::getCreateTime);
        
        Page<ChatMessage> page = messageMapper.selectPage(new Page<>(pageNum, pageSize), queryWrapper);
        
        // 填充用户信息
        fillUserInfo(page.getRecords());
        
        return page;
    }

    /**
     * 获取所有聊天记录(管理后台使用)
     */
    public Page<ChatMessage> getAllChatMessages(Integer pageNum, Integer pageSize, String content) {
        LambdaQueryWrapper<ChatMessage> queryWrapper = new LambdaQueryWrapper<>();
        
        // 如果有搜索内容,添加内容搜索条件
        if (StringUtils.hasText(content)) {
            queryWrapper.like(ChatMessage::getContent, content);
        }
        
        queryWrapper.orderByDesc(ChatMessage::getCreateTime);
        Page<ChatMessage> page = messageMapper.selectPage(new Page<>(pageNum, pageSize), queryWrapper);
        
        // 填充用户信息
        fillUserInfo(page.getRecords());
        
        return page;
    }

    /**
     * 填充用户信息
     */
    private void fillUserInfo(List<ChatMessage> messages) {
        for (ChatMessage message : messages) {
            // 填充发送者信息
            User sender = userMapper.selectById(message.getSenderId());
            message.setSender(sender);
            
            // 填充接收者信息
            User receiver = userMapper.selectById(message.getReceiverId());
            message.setReceiver(receiver);
        }
    }
}