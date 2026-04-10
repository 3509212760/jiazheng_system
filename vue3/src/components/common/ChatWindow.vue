<template>
  <el-dialog
    v-model="dialogVisible"
    :title="title"
    width="800px"
    :close-on-click-modal="false"
    destroy-on-close
    class="chat-dialog"
  >
    <div class="chat-container">
      <!-- 左侧会话列表 -->
      <div class="session-list" v-if="showSessionList">
        <div class="session-header">
          <h3>聊天列表</h3>
        </div>
        <el-scrollbar>
          <div 
            v-for="session in sessions" 
            :key="session.id"
            class="session-item"
            :class="{ 
              active: currentSession?.id === session.id,
              'has-unread': session.unreadCount > 0 && session.lastSenderId !== userId
            }"
          >
            <div class="session-content" @click="selectSession(session)">
              <el-avatar :size="40" :src="getSessionAvatar(session)">
                {{ getSessionName(session)?.charAt(0) || '?' }}
              </el-avatar>
              <div class="session-info">
                <div class="session-name">
                  {{ getSessionName(session) }}
                  <span v-if="session.unreadCount > 0 && session.lastSenderId !== userId" class="unread-indicator"></span>
                </div>
                <div class="last-message">
                  {{ session.lastMessage || '暂无消息' }}
                  <!-- <span v-if="session.lastSenderId === userId" class="message-status">
                    {{ getMessageStatus(session) }}
                  </span> -->
                </div>
              </div>
              <el-badge 
                v-if="session.unreadCount > 0 && session.lastSenderId !== userId" 
                :value="session.unreadCount" 
                class="unread-badge"
              />
            </div>
            <!-- <div class="session-actions" v-if="!isStaff">
              <el-popconfirm
                title="确定要删除这个会话吗？"
                @confirm="deleteSession(session.id)"
                confirm-button-text="确定"
                cancel-button-text="取消"
              >
                <template #reference>
                  <el-icon class="delete-icon"><Delete /></el-icon>
                </template>
              </el-popconfirm>
            </div> -->
          </div>
        </el-scrollbar>
      </div>

      <!-- 右侧聊天区域 -->
      <div class="chat-main">
        <div class="chat-header">
          <span>{{ currentChatName }}</span>
          <!-- <div class="header-actions" v-if="messages.length && !isStaff">
           <el-button type="danger" size="small" @click="confirmClearMessages">
              清空聊天记录
            </el-button>
          </div> -->
        </div>
        
        <!-- 消息列表 -->
        <div class="message-list" ref="messageList">
          <el-scrollbar>
            <div class="messages-container">
              <div 
                v-for="msg in messages" 
                :key="msg.id"
                class="message-item"
                :class="{ 'message-mine': msg.senderId === userId }"
              >
                <el-avatar 
                  :size="36" 
                  :src="msg.senderId === userId ? userAvatar : targetAvatar"
                >
                  {{ msg.senderId === userId ? (userName?.charAt(0) || '?') : (targetName?.charAt(0) || '?') }}
                </el-avatar>
                <div class="message-content">
                  <div class="message-text">{{ msg.content }}</div>
                  <div class="message-time">
                    {{ formatTime(msg.createTime) }}
                    <el-popconfirm
                      v-if="!isStaff && msg.senderId === userId"
                      title="确定要删除这条消息吗？"
                      @confirm="deleteMessage(msg.id)"
                      confirm-button-text="确定"
                      cancel-button-text="取消"
                    >
                      <template #reference>
                        <el-icon class="delete-icon"><Delete /></el-icon>
                      </template>
                    </el-popconfirm>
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
            placeholder="请输入消息"
            @keyup.enter="sendMessage"
            @keydown.enter.prevent
          />
          <el-button type="primary" @click="sendMessage">发送</el-button>
        </div>
      </div>
    </div>
  </el-dialog>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, nextTick, watch } from 'vue'
import { useUserStore } from '@/store/user'
import { formatDate } from '@/utils/dateUtils'
import request from '@/utils/request'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Delete } from '@element-plus/icons-vue'

const props = defineProps({
  modelValue: Boolean,
  targetId: {
    type: [String, Number],
    default: null
  },
  showSessionList: {
    type: Boolean,
    default: true
  }
})

const emit = defineEmits(['update:modelValue'])

const userStore = useUserStore()
const userId = computed(() => userStore.userInfo?.id)
const userName = computed(() => userStore.userInfo?.name || userStore.userInfo?.username)
const userAvatar = computed(() => {
  const avatar = userStore.userInfo?.avatar
  return avatar ? `/api${avatar}` : ''
})

// 聊天相关数据
const sessions = ref([])
const currentSession = ref(null)
const messages = ref([])
const inputMessage = ref('')
const ws = ref(null)
const messageList = ref(null)
const isConnecting = ref(false)
const sentMessageIds = ref(new Set()) // 用于跟踪已发送的消息ID

// 计算属性
const dialogVisible = computed({
  get: () => props.modelValue,
  set: (val) => emit('update:modelValue', val)
})

const title = computed(() => props.showSessionList ? '消息中心' : '在线咨询')

const currentChatName = computed(() => {
  if (!currentSession.value) return ''
  return getSessionName(currentSession.value)
})

const targetName = computed(() => {
  if (!currentSession.value) return ''
  return userStore.userInfo?.roleCode === 'STAFF' 
    ? currentSession.value.user?.name 
    : currentSession.value.staff?.user?.name
})

const targetAvatar = computed(() => {
  if (!currentSession.value) return ''
  if (userStore.userInfo?.roleCode === 'STAFF') {
    const avatar = currentSession.value.user?.avatar
    return avatar ? `/api${avatar}` : ''
  }
  return ''
})

// 添加一个计算属性来判断当前用户是否是服务人员
const isStaff = computed(() => userStore.userInfo?.roleCode === 'STAFF')

// 方法
const getSessionName = (session) => {
  if (!session) return '未知用户';
  
  if (userStore.userInfo?.roleCode === 'STAFF') {
    return session.user?.name || session.user?.username || '未知用户1';
  } else {
    return session.staff?.user?.name || session.staff?.user?.username || '未知用户2';
  }
}

const getSessionAvatar = (session) => {
  if (!session) return '';
  
  if (userStore.userInfo?.roleCode === 'STAFF') {
    const avatar = session.user?.avatar
    return avatar ? `/api${avatar}` : '';
  } else {
    return '';
  }
}

const formatTime = (time) => {
  return formatDate(time, 'HH:mm')
}

// WebSocket连接
const connectWebSocket = () => {
    // 如果已经有连接或正在连接中，则不再创建新连接
    if (ws.value && (ws.value.readyState === WebSocket.OPEN || ws.value.readyState === WebSocket.CONNECTING)) {
        console.log("WebSocket已经连接或正在连接中，不再创建新连接")
        return
    }
    
    // 如果正在连接中，避免重复连接
    if (isConnecting.value) {
        console.log("WebSocket正在连接中，不再创建新连接")
        return
    }
    
    isConnecting.value = true
    console.log("userId.value", userId.value)
    const wsProtocol = window.location.protocol === 'https:' ? 'wss:' : 'ws:'
    // 使用window.location.host来获取当前域名和端口
    // 如果在不同域名下开发，则保留原有的localhost:1233
    const host = window.location.host.includes('localhost') ? 'localhost:1233' : window.location.host
    const wsUrl = `${wsProtocol}//${host}/websocket/chat/${userId.value}`
    console.log('Connecting to WebSocket:', wsUrl)
    
    ws.value = new WebSocket(wsUrl)
    
    ws.value.onopen = () => {
        console.log('WebSocket连接已建立')
        isConnecting.value = false
    }
    
    ws.value.onmessage = (event) => {
        const message = JSON.parse(event.data)
        handleNewMessage(message)
    }
    
    ws.value.onclose = (event) => {
        console.log('WebSocket连接已关闭:', event)
        isConnecting.value = false
        
        // 只有当对话框仍然可见时才尝试重连
        if (!dialogVisible.value) {
            console.log("对话框已关闭，不重连")
            return
        }
        
        // 如果是非正常关闭且对话框仍在显示，则尝试重连
        if (event.code !== 1000 && event.code !== 1001) {
            console.log("非正常关闭，尝试重新连接...")
            setTimeout(() => {
                if (dialogVisible.value) {  // 再次检查对话框是否仍然可见
                    console.log('尝试重新连接...')
                    connectWebSocket()
                }
            }, 3000)
        }
    }
    
    ws.value.onerror = (error) => {
        console.error('WebSocket连接错误:', error)
        isConnecting.value = false
        ElMessage.error('聊天连接失败，正在尝试重新连接...')
    }
}

// 加载会话列表
const loadSessions = async (isAfterCreate = false) => {
  try {
    console.log("开始加载会话列表, userId:", userId.value)
    const params = {
      userId: userId.value,
      pageNum: 1,
      pageSize: 20
    }
    await request.get('/chat/sessions', params, {
      showDefaultMsg: false,
      onSuccess: (data) => {
        console.log("会话列表加载成功:", data)
        sessions.value = data?.records || []
        console.log("会话数量:", sessions.value.length)
        
        // 如果指定了目标ID,选择对应会话
        if (props.targetId) {
          console.log("查找与目标ID相关的会话:", props.targetId);
          const targetSession = sessions.value.find(s => 
            userStore.userInfo?.roleCode === 'STAFF' 
              ? s.userId === props.targetId
              : s.staffId === props.targetId
          )
          
          if (targetSession) {
            console.log("找到对应会话:", targetSession);
            selectSession(targetSession)
          } else if (!isAfterCreate) {
            // 如果没有找到对应会话，但有targetId，且不是创建后的加载，则创建新会话
            console.log("未找到对应会话，创建新会话");
            createNewSession()
          } else {
            // 如果是创建后还是没找到，可能是其他问题
            console.error("创建会话后仍未找到对应会话");
            ElMessage.warning('无法创建聊天会话，请重试')
          }
        } else if (sessions.value.length > 0 && !currentSession.value) {
          // 如果没有指定目标ID，但有会话列表，选择第一个
          console.log("未指定目标ID，选择第一个会话");
          selectSession(sessions.value[0])
        } else if (sessions.value.length === 0) {
          console.log("没有可用的会话");
          currentSession.value = null;
          messages.value = [];
        }
      },
      onError: (error) => {
        console.error('加载会话列表失败:', error)
        ElMessage.error('加载会话失败，请重试')
      }
    })
  } catch (error) {
    console.error('加载会话列表失败:', error)
    ElMessage.error('加载会话失败，请重试')
  }
}

// 加载聊天记录
const loadMessages = async (sessionId) => {
  if (!sessionId) {
    console.error("无效的会话ID")
    return
  }
  
  try {
    console.log("开始加载消息, sessionId:", sessionId)
    await request.get('/chat/messages', {
      sessionId,
      pageNum: 1,
      pageSize: 50
    }, {
      showDefaultMsg: false,
      onSuccess: (data) => {
        console.log("消息加载成功:", data)
        messages.value = data?.records || []
        console.log("消息数量:", messages.value.length)
        nextTick(() => {
          scrollToBottom()
        })
      },
      onError: (error) => {
        console.error('加载聊天记录失败:', error)
      }
    })
  } catch (error) {
    console.error('加载聊天记录失败:', error)
    throw error
  }
}

// 选择会话
const selectSession = async (session) => {
  console.log("选择会话:", session)
  if (!session || !session.id) {
    console.error("无效的会话对象:", session)
    return
  }
  
  currentSession.value = session
  console.log("当前会话", currentSession.value.staff)
  // 加载消息前清空当前消息列表，避免显示上一个会话的消息
  messages.value = []
  
  try {
    console.log("加载会话消息, sessionId:", session.id)
    await loadMessages(session.id)
    
    // 标记消息为已读
    if (session.unreadCount > 0) {
      markMessagesAsRead(session.id)
    }
  } catch (error) {
    console.error("加载会话消息失败:", error)
    ElMessage.error("加载会话消息失败，请重试")
  }
}

// 发送消息
const sendMessage = async () => {
  if (!inputMessage.value?.trim()) {
    return
  }
  
  // 检查是否有当前会话
  if (!currentSession.value) {
    // 如果有目标ID但没有当前会话，尝试创建一个新会话
    console.log("尝试创建新会话，targetId:", props.targetId)
    if (props.targetId) {
      console.log("尝试创建新会话，targetId:", props.targetId)
      ElMessage.info('正在创建会话，请稍候...')
      await createNewSession()
      
      // 创建会话后再次检查
      if (!currentSession.value) {
        ElMessage.warning('无法创建聊天会话，请刷新页面重试')
        return
      }
    } else if (sessions.value.length > 0) {
      // 如果有会话列表但没选择会话，提示选择
      ElMessage.warning('请先选择一个聊天对象')
      return
    } else {
      // 没有会话也没有目标ID
      ElMessage.warning('暂无可用的聊天对象')
      return
    }
  }
  
  const content = inputMessage.value.trim()
  const message = {
    receiverId: userStore.userInfo?.roleCode === 'STAFF' 
      ? currentSession.value?.userId
      : currentSession.value?.staff?.userId,
    content: content
  }
  
  // 检查接收者ID是否存在
  if (!message.receiverId) {
    console.error("无法确定消息接收者，当前会话:", currentSession.value)
    ElMessage.warning('无法确定消息接收者，请重新选择聊天对象')
    return
  }
  
  console.log('准备发送消息:', message)
  
  // 检查WebSocket连接状态并确保连接
  let connectionReady = false
  
  if (!ws.value || ws.value.readyState !== WebSocket.OPEN) {
    console.log("WebSocket未连接或已关闭，尝试重新连接")
    
    // 避免多个同时发生的消息都尝试重连
    if (!isConnecting.value) {
      connectWebSocket()
      
      // 等待连接建立，最多等待2秒
      for (let i = 0; i < 10; i++) {
        await new Promise(resolve => setTimeout(resolve, 200))
        if (ws.value && ws.value.readyState === WebSocket.OPEN) {
          console.log("WebSocket连接已建立，可以发送消息")
          connectionReady = true
          break
        }
      }
      
      if (!connectionReady) {
        console.error("WebSocket连接超时")
        ElMessage.error('聊天连接失败，请重试')
        return
      }
    } else {
      // 如果已经在连接中，等待一小段时间
      console.log("WebSocket正在连接中，等待连接完成")
      await new Promise(resolve => setTimeout(resolve, 1000))
      if (!ws.value || ws.value.readyState !== WebSocket.OPEN) {
        console.error("等待WebSocket连接超时")
        ElMessage.error('聊天连接失败，请重试')
        return
      }
      connectionReady = true
    }
  } else {
    connectionReady = true
  }
  
  // 发送消息
  if (!connectionReady) {
    ElMessage.error('无法建立聊天连接，请重试')
    return
  }
  
  try {
    console.log("WebSocket状态:", ws.value.readyState)
    ws.value.send(JSON.stringify(message))
    console.log("消息已通过WebSocket发送")
    
    // 生成一个临时ID，用于去重
    const tempId = Date.now()
    
    // 立即在本地添加消息
    const localMessage = {
      id: tempId, // 临时ID
      sessionId: currentSession.value.id,
      senderId: userId.value,
      receiverId: message.receiverId,
      content: content,
      createTime: new Date().toISOString(),
      readStatus: 0,
      messageType: 1
    }
    
    // 将临时ID添加到已发送集合中
    sentMessageIds.value.add(tempId.toString())
    
    messages.value.push(localMessage)
    
    // 更新会话的最后一条消息
    currentSession.value.lastMessage = content
    
    // 滚动到底部
    nextTick(() => {
      scrollToBottom()
    })
    
    inputMessage.value = ''
    
    // 60秒后清理此临时ID，避免内存泄漏
    setTimeout(() => {
      sentMessageIds.value.delete(tempId.toString())
    }, 60000)
  } catch (error) {
    console.error("发送消息失败:", error)
    ElMessage.error('发送消息失败，请重试')
  }
}

// 处理新消息
const handleNewMessage = (message) => {
  console.log("收到WebSocket消息:", message)
  
  // 检查这条消息是否与最近发送的消息重复
  if (message.senderId === userId.value) {
    // 如果是自己发送的消息，检查是否已经在列表中
    const isDuplicate = messages.value.some(m => {
      // 匹配条件：1. 内容相同 2. 发送时间接近（5秒内） 3. 发送者相同
      const timeMatch = !m.createTime || !message.createTime || 
                       Math.abs(new Date(m.createTime) - new Date(message.createTime)) < 5000;
      
      return m.content === message.content && 
             m.senderId === message.senderId && 
             m.receiverId === message.receiverId &&
             timeMatch;
    });
    
    if (isDuplicate) {
      console.log("检测到重复消息，忽略:", message);
      return;
    }
  }
  
  // 消息不是重复的，继续处理
  if (!currentSession.value) {
    // 如果没有当前会话，但收到了消息，需要重新加载会话列表
    loadSessions();
  } else if (message.sessionId && message.sessionId === currentSession.value.id) {
    // 如果消息属于当前会话，添加到消息列表
    messages.value.push(message);
    
    // 如果是别人发的消息，标记为已读
    if (message.senderId !== userId.value) {
      markMessagesAsRead(currentSession.value.id);
    }
    
    // 更新会话的最后一条消息
    if (currentSession.value) {
      currentSession.value.lastMessage = message.content;
      currentSession.value.lastSenderId = message.senderId;
    }
    
    // 滚动到底部
    nextTick(() => {
      scrollToBottom();
    });
  } else {
    // 如果消息不属于当前会话，只更新会话列表中相应会话的未读数
    const sessionIndex = sessions.value.findIndex(s => s.id === message.sessionId);
    if (sessionIndex > -1) {
      // 更新会话的最后一条消息和未读数
      sessions.value[sessionIndex].lastMessage = message.content;
      sessions.value[sessionIndex].lastSenderId = message.senderId;
      if (message.senderId !== userId.value) {
        sessions.value[sessionIndex].unreadCount = (sessions.value[sessionIndex].unreadCount || 0) + 1;
      }
    } else {
      // 如果在当前会话列表中找不到这条消息的会话，重新加载会话列表
      loadSessions();
    }
  }
}

// 标记消息已读
const markMessagesAsRead = async (sessionId) => {
  try {
    await request.post('/chat/messages/read?sessionId=' + sessionId + '&userId=' + userId.value, null, {
      showDefaultMsg: false,
      onSuccess: () => {
        const session = sessions.value.find(s => s.id === sessionId)
        if (session) {
          session.unreadCount = 0
        }
      },
      onError: (error) => {
        console.error('标记消息已读失败:', error)
      }
    })
  } catch (error) {
    console.error('标记消息已读失败:', error)
  }
}

// 滚动到底部
const scrollToBottom = () => {
  const container = messageList.value?.querySelector('.el-scrollbar__wrap')
  if (container) {
    container.scrollTop = container.scrollHeight
  }
}

// 创建新会话
const createNewSession = async () => {
  try {
    // 确定当前用户是staff还是普通用户
    const isCurrentUserStaff = userStore.userInfo?.roleCode === 'STAFF';
    const userIdParam = isCurrentUserStaff ? props.targetId : userStore.userInfo?.id;
    const staffIdParam = isCurrentUserStaff ? userStore.userInfo?.id : props.targetId;
    
    console.log("创建会话参数:", { userId: userIdParam, staffId: staffIdParam });
    
    await request.post(`/chat/sessions?userId=${userIdParam}&staffId=${staffIdParam}`, null, {
      showDefaultMsg: false,
      onSuccess: (data) => {
        // 如果创建成功并返回了会话数据，直接使用
        if (data && data.id) {
          currentSession.value = data;
          messages.value = [];
          console.log("会话创建成功，直接使用:", data);
        } else {
          // 否则重新加载会话列表并查找新创建的会话
          console.log("会话创建成功，重新加载会话列表");
          loadSessions(true); // 传入参数表示这是创建后的加载
        }
      },
      onError: (error) => {
        console.error('创建会话失败:', error)
        ElMessage.error('创建会话失败')
      }
    })
  } catch (error) {
    console.error('创建会话失败:', error)
  }
}

// 删除单条消息
const deleteMessage = async (messageId) => {
  try {
    await request.delete(`/chat/messages/${messageId}`, null, {
      successMsg: '删除成功',
      onSuccess: () => {
        // 从本地消息列表中移除
        messages.value = messages.value.filter(msg => msg.id !== messageId)
      }
    })
  } catch (error) {
    console.error('删除消息失败:', error)
  }
}

// 确认清空聊天记录
const confirmClearMessages = () => {
  if (!currentSession.value) return
  
  ElMessageBox.confirm(
    '确定要清空所有聊天记录吗？此操作不可恢复。',
    '警告',
    {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    }
  ).then(() => {
    clearMessages()
  }).catch(() => {
    // 用户取消操作
  })
}

// 清空聊天记录
const clearMessages = async () => {
  if (!currentSession.value) return
  
  try {
    await request.delete(`/chat/sessions/${currentSession.value.id}/messages`, null, {
      successMsg: '聊天记录已清空',
      onSuccess: () => {
        messages.value = []
        // 更新当前会话的最后一条消息
        if (currentSession.value) {
          currentSession.value.lastMessage = ''
        }
        // 同步更新 sessions 列表
        const session = sessions.value.find(s => s.id === currentSession.value.id)
        if (session) {
          session.lastMessage = ''
        }
      }
    })
  } catch (error) {
    console.error('清空聊天记录失败:', error)
  }
}

// 删除会话
const deleteSession = async (sessionId) => {
  try {
    await request.delete(`/chat/sessions/${sessionId}`, null, {
      successMsg: '会话已删除',
      onSuccess: () => {
        // 从会话列表中移除
        sessions.value = sessions.value.filter(s => s.id !== sessionId)
        // 如果删除的是当前会话，则清空当前会话和消息
        if (currentSession.value && currentSession.value.id === sessionId) {
          currentSession.value = null
          messages.value = []
        }
        // 如果还有其他会话，选择第一个
        if (sessions.value.length > 0 && !currentSession.value) {
          selectSession(sessions.value[0])
        }
      }
    })
  } catch (error) {
    console.error('删除会话失败:', error)
  }
}

// 获取消息状态
const getMessageStatus = (session) => {
  // 如果最后发送者是当前用户，显示已读/未读状态
  if (session.lastSenderId === userId.value) {
    return session.unreadCount > 0 ? '未读' : '已读';
  }
  return '';
}

// 生命周期钩子
onMounted(async () => {
  console.log("ChatWindow 组件挂载, dialogVisible:", dialogVisible.value)
  if (dialogVisible.value) {
    console.log("对话框初始可见，初始化会话和连接")
    try {
      await loadSessions()
      connectWebSocket()
    } catch (error) {
      console.error("初始化聊天失败:", error)
    }
  } else {
    console.log("对话框初始隐藏，暂不加载会话和连接")
  }
})

onUnmounted(() => {
  console.log("ChatWindow 组件卸载")
  // 组件卸载时确保WebSocket连接关闭
  closeWebSocket()
})

// 关闭WebSocket连接
const closeWebSocket = () => {
  if (ws.value) {
    // 只有在连接已打开或正在连接的情况下才关闭
    if (ws.value.readyState === WebSocket.OPEN || ws.value.readyState === WebSocket.CONNECTING) {
      console.log("关闭WebSocket连接")
      ws.value.close(1000, "正常关闭") // 使用1000表示正常关闭
    } else {
      console.log("WebSocket连接已经处于关闭状态")
    }
    ws.value = null
    isConnecting.value = false
  }
}

// 防抖函数，避免频繁操作
const debounce = (fn, delay) => {
  let timer = null
  return function(...args) {
    if (timer) clearTimeout(timer)
    timer = setTimeout(() => {
      fn.apply(this, args)
    }, delay)
  }
}

// 防抖处理对话框状态变化
const handleDialogChange = debounce(async (val) => {
  console.log("处理对话框状态变化(防抖后):", val)
  if (val) {
    console.log("对话框打开，加载会话列表")
    try {
      await loadSessions()
      // 只有在没有WebSocket连接或连接已关闭时才创建新连接
      if (!ws.value || ws.value.readyState !== WebSocket.OPEN) {
        console.log("WebSocket未连接或已关闭，建立连接")
        connectWebSocket()
      } else {
        console.log("WebSocket已连接，无需重新连接")
      }
    } catch (error) {
      console.error("打开对话框后初始化失败:", error)
    }
  } else {
    console.log("对话框关闭，关闭WebSocket连接")
    closeWebSocket()
    // 清空当前会话和消息
    currentSession.value = null
    messages.value = []
  }
}, 300)

// 监听对话框显示状态
watch(dialogVisible, (val) => {
  console.log("对话框显示状态变化:", val)
  handleDialogChange(val)
})

// 监听当前用户ID变化，确保WebSocket连接使用正确的用户ID
watch(userId, (newVal, oldVal) => {
  console.log("用户ID变化:", oldVal, "->", newVal)
  if (newVal && newVal !== oldVal && dialogVisible.value) {
    console.log("用户ID变化且对话框可见，重新连接WebSocket")
    closeWebSocket()
    connectWebSocket()
  }
})
</script>

<style lang="scss" scoped>
.chat-dialog {
  :deep(.el-dialog__body) {
    padding: 0;
  }
}

.chat-container {
  display: flex;
  height: 600px;
  
  .session-list {
    width: 280px;
    border-right: 1px solid #e0e0e0;
    display: flex;
    flex-direction: column;
    
    .session-header {
      padding: 15px;
      border-bottom: 1px solid #e0e0e0;
      
      h3 {
        margin: 0;
        font-size: 16px;
      }
    }
    
    .session-item {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 12px;
      cursor: pointer;
      transition: all 0.3s;
      
      &:hover {
        background-color: #f5f7fa;
      }
      
      &.active {
        background-color: #ecf5ff;
      }
      
      &.has-unread {
        background-color: rgba(64, 158, 255, 0.1);
        font-weight: bold;
      }
      
      .session-content {
        display: flex;
        align-items: center;
        flex: 1;
      }
      
      .session-actions {
        opacity: 0;
        transition: opacity 0.3s;
        
        .delete-icon {
          color: #999;
          font-size: 16px;
          
          &:hover {
            color: #f56c6c;
          }
        }
      }
      
      &:hover .session-actions {
        opacity: 1;
      }
      
      .session-info {
        flex: 1;
        margin-left: 12px;
        overflow: hidden;
        
        .session-name {
          font-size: 14px;
          margin-bottom: 4px;
          
          .unread-indicator {
            display: inline-block;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background-color: #f56c6c;
            margin-left: 5px;
          }
        }
        
        .last-message {
          font-size: 12px;
          color: #999;
          white-space: nowrap;
          overflow: hidden;
          text-overflow: ellipsis;
          
          .message-status {
            font-size: 12px;
            color: #909399;
            margin-left: 5px;
          }
        }
      }
      
      .unread-badge {
        margin-left: 8px;
      }
    }
  }
  
  .chat-main {
    flex: 1;
    display: flex;
    flex-direction: column;
    
    .chat-header {
      padding: 15px;
      border-bottom: 1px solid #e0e0e0;
      font-size: 16px;
      font-weight: 500;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    
    .message-list {
      flex: 1;
      padding: 20px;
      overflow-y: auto;
      
      .message-item {
        display: flex;
        margin-bottom: 20px;
        
        &.message-mine {
          flex-direction: row-reverse;
          
          .message-content {
            margin-left: 0;
            margin-right: 12px;
            
            .message-text {
              background-color: #95ec69;
            }
          }
        }
        
        .message-content {
          margin-left: 12px;
          max-width: 70%;
          
          .message-text {
            padding: 10px 15px;
            background-color: #f5f5f5;
            border-radius: 4px;
            word-break: break-all;
          }
          
          .message-time {
            display: flex;
            align-items: center;
            justify-content: space-between;
            font-size: 12px;
            color: #999;
            margin-top: 4px;
            
            .delete-icon {
              cursor: pointer;
              color: #999;
              font-size: 14px;
              margin-left: 5px;
              opacity: 0;
              transition: opacity 0.3s;
              
              &:hover {
                color: #f56c6c;
              }
            }
          }
        }
      }
    }
    
    .chat-input {
      padding: 15px;
      border-top: 1px solid #e0e0e0;
      display: flex;
      align-items: flex-end;
      gap: 10px;
      
      .el-input {
        flex: 1;
      }
      
      .el-button {
        height: 32px;
      }
    }
  }
}
</style> 