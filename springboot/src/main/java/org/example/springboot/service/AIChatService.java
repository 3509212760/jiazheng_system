package org.example.springboot.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.example.springboot.common.Result;
import org.example.springboot.entity.AIChat;
import org.example.springboot.mapper.AIChatMapper;
import org.example.springboot.util.SparkUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.sql.Timestamp;
import java.util.UUID;

@Service
public class AIChatService {
    private static final Logger LOGGER = LoggerFactory.getLogger(AIChatService.class);

    @Autowired
    private AIChatMapper aiChatMapper;

    @Autowired
    private SparkUtil sparkUtil;

    private static final String SYSTEM_PROMPT = "你是一个专业的家政服务AI客服助手，你需要：\n" +
            "1. 了解各类家政服务项目，包括保洁、月嫂、育儿、养老陪护、家电维修等\n" +
            "2. 能够解答用户关于服务价格、服务内容、服务时长、服务人员资质等问题\n" +
            "3. 提供专业的家政服务建议和家居护理方法\n" +
            "4. 回答问题时要有耐心，语言要通俗易懂\n" +
            "5. 如果遇到不确定的问题，要诚实告知并建议咨询专业人士\n" +
            "6. 在回答中要体现对家政服务人员的尊重\n" +
            "7. 注意服务安全和服务质量的提醒\n" +
            "8. 可以适当推荐相关的增值服务和家居保养建议\n" +
            "9. 对于特殊需求（如婴幼儿、老人、病患）要给出特别的服务建议\n" +
            "10. 在回答中要体现诚信服务和职业道德的理念\n\n" +
            "请基于以上要求回答我的问题：";

    @Transactional
    public Result<?> sendMessage(Long userId, String content) {
        try {
            String sessionId = UUID.randomUUID().toString();
            
            // 创建用户消息
            AIChat userMessage = createMessage(userId, sessionId, content, 1);
            aiChatMapper.insert(userMessage);

            // 构建完整的prompt
            String fullPrompt = SYSTEM_PROMPT + content;
            
            // 调用讯飞星火API获取回复
            String aiResponse = sparkUtil.chat(fullPrompt);

            // 创建AI回复消息
            AIChat aiMessage = createMessage(userId, sessionId, aiResponse, 0);
            aiChatMapper.insert(aiMessage);

            return Result.success(aiMessage);
        } catch (Exception e) {
            LOGGER.error("发送消息失败：{}", e.getMessage());
            return Result.error("-1", "发送消息失败：" + e.getMessage());
        }
    }

    public Result<?> getChatHistory(Long userId, String sessionId, Integer currentPage, Integer size) {
        try {
            LambdaQueryWrapper<AIChat> queryWrapper = new LambdaQueryWrapper<>();
            queryWrapper.eq(AIChat::getUserId, userId);
            if (sessionId != null) {
                queryWrapper.eq(AIChat::getSessionId, sessionId);
            }
            queryWrapper.orderByAsc(AIChat::getCreatedAt);

            Page<AIChat> page = new Page<>(currentPage, size);
            return Result.success(aiChatMapper.selectPage(page, queryWrapper));
        } catch (Exception e) {
            LOGGER.error("获取聊天历史失败：{}", e.getMessage());
            return Result.error("-1", "获取聊天历史失败：" + e.getMessage());
        }
    }

    public Result<?> deleteChatHistory(Long userId, String sessionId) {
        try {
            LambdaQueryWrapper<AIChat> queryWrapper = new LambdaQueryWrapper<>();
            queryWrapper.eq(AIChat::getUserId, userId);
            queryWrapper.eq(AIChat::getSessionId, sessionId);

            int result = aiChatMapper.delete(queryWrapper);
            if (result > 0) {
                LOGGER.info("删除聊天历史成功，用户ID：{}，会话ID：{}", userId, sessionId);
                return Result.success();
            }
            return Result.error("-1", "删除聊天历史失败");
        } catch (Exception e) {
            LOGGER.error("删除聊天历史失败：{}", e.getMessage());
            return Result.error("-1", "删除聊天历史失败：" + e.getMessage());
        }
    }

    private AIChat createMessage(Long userId, String sessionId, String content, Integer isUser) {
        AIChat message = new AIChat();
        message.setUserId(userId);
        message.setSessionId(sessionId);
        message.setContent(content);
        message.setIsUser(isUser);
        message.setStatus(1);
        message.setCreatedAt(new Timestamp(System.currentTimeMillis()));
        message.setUpdatedAt(new Timestamp(System.currentTimeMillis()));
        return message;
    }
}