 package org.example.springboot.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.example.springboot.common.Result;
import org.example.springboot.service.AIChatService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "AI客服接口")
@RestController
@RequestMapping("/ai-chat")
public class AIChatController {
    private static final Logger LOGGER = LoggerFactory.getLogger(AIChatController.class);

    @Autowired
    private AIChatService aiChatService;

    @Operation(summary = "发送消息")
    @PostMapping("/send/{userId}")
    public Result<?> sendMessage(
            @PathVariable Long userId,
            @RequestParam String content) {
        return aiChatService.sendMessage(userId, content);
    }

    @Operation(summary = "获取聊天历史")
    @GetMapping("/history")
    public Result<?> getChatHistory(
            @RequestParam Long userId,
            @RequestParam(required = false) String sessionId,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "20") Integer size) {
        return aiChatService.getChatHistory(userId, sessionId, currentPage, size);
    }

    @Operation(summary = "删除聊天历史")
    @DeleteMapping("/history")
    public Result<?> deleteChatHistory(
            @RequestParam Long userId,
            @RequestParam String sessionId) {
        return aiChatService.deleteChatHistory(userId, sessionId);
    }
}