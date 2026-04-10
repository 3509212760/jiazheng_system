<template>
  <div class="ai-chat-page">
    <div class="page-container">
      <!-- 左侧区域 -->
      <div class="left-section">
        <div class="logo-section">
          <el-icon class="chat-icon" :size="64"><Message /></el-icon>
          <h1 class="title">智能家政助手</h1>
           <div style="font-size: 14px;  margin-top: 30px;">模型：讯飞星火</div>
        </div>
        <!-- <div class="features">
          <div class="feature-item">
            <el-icon><Timer /></el-icon>
            <div class="feature-text">
              <h3>24小时在线服务</h3>
              <p>随时解答您的家政服务问题</p>
            </div>
          </div>
          <div class="feature-item">
            <el-icon><Document /></el-icon>
            <div class="feature-text">
              <h3>专业知识解答</h3>
              <p>提供专业的家政服务咨询和建议</p>
            </div>
          </div>
          <div class="feature-item">
            <el-icon><Connection /></el-icon>
            <div class="feature-text">
              <h3>智能推荐服务</h3>
              <p>根据您的需求推荐合适的服务</p>
            </div>
          </div>
        </div> -->
      </div>

      <!-- 右侧聊天区域 -->
      <div class="chat-section">
        <div class="ai-chat-container">
          <!-- 消息列表 -->
          <div class="message-list" ref="messageList">
            <el-scrollbar>
              <div class="messages-container">
                <div v-if="messages.length === 0" class="welcome-message">
                  <el-empty description="开始与家政服务助手聊天吧">
                    <el-button type="primary" @click="focusInput">开始聊天</el-button>
                  </el-empty>
                </div>
                <div 
                  v-for="msg in messages" 
                  :key="msg.id"
                  class="message-item"
                  :class="{ 'message-mine': msg.isUser === 1 }"
                >
                  <el-avatar 
                    :size="36" 
                    :src="msg.isUser === 1 ? userAvatar : ''"
                    :icon="msg.isUser === 1 ? '' : 'ChatRound'"
                    :class="msg.isUser === 1 ? 'user-avatar' : 'ai-avatar'"
                    shape="circle"
                  >
                    {{ msg.isUser === 1 ? (userName?.charAt(0) || '我') : 'AI' }}
                  </el-avatar>
                  <div class="message-content">
                    <div class="message-text">{{ msg.content }}</div>
                    <div class="message-time">
                      {{ formatTime(msg.createdAt) }}
                    </div>
                  </div>
                </div>
              </div>
            </el-scrollbar>
          </div>

          <!-- 输入区域 -->
          <div class="chat-input">
            <el-input
              v-model="inputMessage"
              type="textarea"
              :rows="3"
              placeholder="请输入您关于家政服务的问题..."
              @keyup.enter="sendMessage"
              @keydown.enter.prevent
              ref="inputRef"
            />
            <div class="button-group">
              <el-button type="primary" @click="sendMessage" :loading="loading">发送</el-button>
              <el-button @click="clearChat">清空对话</el-button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, nextTick, onMounted } from 'vue'
import { useUserStore } from '@/store/user'
import { ElMessage, ElMessageBox } from 'element-plus'
import request from '@/utils/request'
import { ChatRound, Message, Timer, Document, Connection } from '@element-plus/icons-vue'
import fileUtils from '@/utils/fileUtils'
import { useRouter } from 'vue-router'

const router = useRouter()
const userStore = useUserStore()
const userId = computed(() => userStore.userInfo?.id)
const userName = computed(() => userStore.userInfo?.name || userStore.userInfo?.username || '我')
const userAvatar = computed(() => {
  const avatar = userStore.userInfo?.avatar
  return avatar ? fileUtils.getImageUrl(avatar) : ''
})

// 聊天相关数据
const messages = ref([])
const inputMessage = ref('')
const loading = ref(false)
const messageList = ref(null)
const inputRef = ref(null)
const currentSessionId = ref('')

// 格式化时间
const formatTime = (time) => {
  if (!time) return ''
  const date = new Date(time)
  return `${date.getHours().toString().padStart(2, '0')}:${date.getMinutes().toString().padStart(2, '0')}`
}

// 聚焦输入框
const focusInput = () => {
  nextTick(() => {
    inputRef.value?.focus()
  })
}

// 加载聊天历史
const loadChatHistory = async () => {
  if (!userId.value) {
    ElMessage.warning('请先登录')
    router.push('/login')
    return
  }

  try {
    const params = {
      userId: userId.value,
      currentPage: 1,
      size: 50
    }
    const response = await request.get('/ai-chat/history', params)

    if (response && response.records) {
      messages.value = response.records.sort((a, b) => {
        return new Date(a.createdAt) - new Date(b.createdAt)
      })
      
      // 如果有消息，获取最后一条消息的sessionId
      if (messages.value.length > 0) {
        currentSessionId.value = messages.value[0].sessionId
      }
      
      scrollToBottom()
    }
  } catch (error) {
    console.error('获取聊天历史失败:', error)
  }
}

// 发送消息
const sendMessage = async () => {
  if (!inputMessage.value.trim()) {
    return
  }

  if (!userId.value) {
    ElMessage.warning('请先登录')
    router.push('/login')
    return
  }

  loading.value = true
  try {
    const params = {
      content: inputMessage.value.trim()
    }
    const response = await request.post(`/ai-chat/send/${userId.value}?content=${inputMessage.value.trim()}`)

    if (response) {
      // 清空输入框
      inputMessage.value = ''
      // 重新加载消息
      loadChatHistory()
    }
  } catch (error) {
    console.error('发送消息失败:', error)
    ElMessage.error('发送消息失败，请重试')
  } finally {
    loading.value = false
  }
}

// 清空聊天记录
const clearChat = async () => {
  if (!currentSessionId.value) {
    ElMessage.warning('没有可清空的聊天记录')
    return
  }

  try {
    await ElMessageBox.confirm('确定要清空所有聊天记录吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    })

    await request.delete('/ai-chat/history', {
      params: {
        userId: userId.value,
        sessionId: currentSessionId.value
      }
    })

    messages.value = []
    currentSessionId.value = ''
    ElMessage.success('聊天记录已清空')
  } catch (error) {
    if (error !== 'cancel') {
      console.error('清空聊天记录失败:', error)
      ElMessage.error('清空聊天记录失败，请重试')
    }
  }
}

// 滚动到底部
const scrollToBottom = () => {
  nextTick(() => {
    if (messageList.value) {
      const scrollbar = messageList.value.querySelector('.el-scrollbar__wrap')
      if (scrollbar) {
        scrollbar.scrollTop = scrollbar.scrollHeight
      }
    }
  })
}

onMounted(() => {
  loadChatHistory()
  focusInput()
})
</script>

<style scoped>
.ai-chat-page {
  padding: 24px;
  min-height: calc(100vh - 64px);
  margin-top: 64px;
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
}

.page-container {
  max-width: 1400px;
  margin: 0 auto;
  display: flex;
  gap: 48px;
  height: calc(100vh - 112px);
}

/* 左侧区域样式 */
.left-section {
  flex: 0 0 360px;
  padding: 40px 20px;
  display: flex;
  height: 100%;
  justify-content: center;
  flex-direction: column;
  gap: 48px;
}

.logo-section {
  text-align: center;
}

.chat-icon {
  font-size: 64px;
  color: var(--el-color-primary);
  margin-bottom: 16px;
}

.title {
  font-size: 28px;
  font-weight: 600;
  color: var(--el-text-color-primary);
  margin: 16px 0;
  background: linear-gradient(135deg, var(--el-color-primary), var(--el-color-primary-light-3));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}

.features {
  display: flex;
  flex-direction: column;
  gap: 32px;
}

.feature-item {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  padding: 16px;
  border-radius: 12px;
  background: white;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
  transition: transform 0.3s ease;
}

.feature-item:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.feature-item .el-icon {
  font-size: 24px;
  color: var(--el-color-primary);
  background: var(--el-color-primary-light-9);
  padding: 12px;
  border-radius: 12px;
}

.feature-text {
  flex: 1;
}

.feature-text h3 {
  font-size: 16px;
  font-weight: 600;
  color: var(--el-text-color-primary);
  margin: 0 0 8px 0;
}

.feature-text p {
  font-size: 14px;
  color: var(--el-text-color-secondary);
  margin: 0;
  line-height: 1.5;
}

/* 右侧聊天区域样式 */
.chat-section {
  flex: 1;
  min-width: 0;
}

.ai-chat-container {
  height: 100%;
  display: flex;
  flex-direction: column;
  background: white;
  border-radius: 16px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.message-list {
  flex: 1;
  overflow: hidden;
  padding: 20px;
  background-color: transparent;
  border-radius: 12px;
}

.messages-container {
  display: flex;
  flex-direction: column;
  gap: 20px;
  padding-bottom: 16px;
}

.welcome-message {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100%;
  margin: 40px 0;
}

.message-item {
  display: flex;
  gap: 12px;
  max-width: 85%;
  opacity: 0;
  animation: fadeIn 0.3s ease forwards;
  align-items: flex-start;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.message-mine {
  flex-direction: row-reverse;
  align-self: flex-end;
}

.message-content {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.message-text {
  padding: 12px 16px;
  border-radius: 16px;
  background-color: white;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
  line-height: 1.6;
  white-space: pre-wrap;
  word-break: break-word;
  transition: all 0.3s ease;
  text-align: left;
}

.message-mine .message-text {
  background: linear-gradient(135deg, var(--el-color-primary-light-7), var(--el-color-primary-light-9));
  color: var(--el-color-primary-dark-2);
  box-shadow: 0 2px 12px rgba(var(--el-color-primary-rgb), 0.1);
}

.message-time {
  font-size: 12px;
  color: var(--el-text-color-secondary);
  align-self: flex-end;
  margin: 0 4px;
  opacity: 0.8;
}

.chat-input {
  margin-top: 20px;
  display: flex;
  flex-direction: column;
  gap: 12px;
  background: white;
  padding: 16px;
  border-radius: 12px;
  box-shadow: 0 -4px 12px rgba(0, 0, 0, 0.05);
}

.button-group {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
}

:deep(.el-avatar) {
  width: 36px !important;
  height: 36px !important;
  line-height: 36px !important;
  flex-shrink: 0;
  display: flex !important;
  align-items: center !important;
  justify-content: center !important;
  font-size: 14px !important;
}

:deep(.el-avatar.is-circle) {
  border-radius: 50% !important;
}

.ai-avatar {
  background: linear-gradient(135deg, #4CAF50, #45a049) !important;
  color: white !important;
  box-shadow: 0 2px 8px rgba(76, 175, 80, 0.2);
  transition: transform 0.3s ease;
}

.user-avatar {
  background: linear-gradient(135deg, var(--el-color-primary), var(--el-color-primary-light-3)) !important;
  color: white !important;
  box-shadow: 0 2px 8px rgba(var(--el-color-primary-rgb), 0.2);
  transition: transform 0.3s ease;
}

.ai-avatar:hover, .user-avatar:hover {
  transform: scale(1.05);
}

:deep(.el-textarea__inner) {
  resize: none;
  border-radius: 12px;
  padding: 12px 16px;
  min-height: 60px !important;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
  border: 1px solid var(--el-border-color-lighter);
  transition: all 0.3s ease;
}

:deep(.el-textarea__inner:focus) {
  box-shadow: 0 4px 12px rgba(var(--el-color-primary-rgb), 0.1);
  border-color: var(--el-color-primary-light-5);
}

:deep(.el-button) {
  border-radius: 10px;
  padding: 12px 24px;
  font-weight: 500;
  transition: all 0.3s ease;
}

:deep(.el-button:not(.is-disabled):hover) {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

:deep(.el-empty__description) {
  font-size: 1.1rem;
  color: var(--el-text-color-secondary);
  margin-top: 16px;
}
</style> 