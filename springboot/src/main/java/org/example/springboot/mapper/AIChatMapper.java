 package org.example.springboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.springboot.entity.AIChat;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AIChatMapper extends BaseMapper<AIChat> {
}