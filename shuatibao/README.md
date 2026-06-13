# 刷题宝 (ShuatiBao) - 智能题库管理系统

## 第一部分：项目题目及其基本说明

### 1.1 项目名称
刷题宝 (ShuatiBao)

### 1.2 项目简介
刷题宝是一款智能题库管理系统，专为学生和教育工作者设计，提供便捷的文档解析、题库管理、错题整理和练习功能。用户可以通过上传Word或PDF文档自动生成题库，支持多种题型（单选、多选、判断、填空），并具备智能错题本功能，帮助用户高效复习和提高学习效率。

### 1.3 项目目标
- 简化题库创建流程，通过文档解析自动生成结构化题库
- 提供全面的题库管理功能，支持多种题型
- 智能错题本，帮助用户针对性复习
- 友好的用户界面，提升学习体验

### 1.4 技术栈
- **开发平台**：Android Studio
- **开发语言**：Java
- **数据库**：SQLite
- **文档解析**：百度OCR API
- **UI框架**：Material Design

## 第二部分：项目计划进度

### 2.1 总体开发周期
| 阶段 | 时间范围 | 主要任务 |
|------|----------|----------|
| 需求分析 | 第1-2周 | 收集需求，确定功能范围 |
| 系统设计 | 第3-4周 | 架构设计，数据库设计 |
| 核心功能开发 | 第5-8周 | 文档解析、题库管理、练习功能 |
| 界面设计与优化 | 第9-10周 | UI设计，用户体验优化 |
| 测试与调试 | 第11-12周 | 功能测试，bug修复 |
| 发布与维护 | 第13周 | 应用发布，后续维护 |

### 2.2 里程碑
1. **需求分析完成**：确定所有功能需求和技术方案
2. **数据库设计完成**：完成数据库表结构设计
3. **核心功能实现**：实现文档解析、题库管理、练习功能
4. **UI设计完成**：完成所有界面设计和交互逻辑
5. **测试完成**：通过功能测试和性能测试
6. **应用发布**：发布正式版本到应用商店

## 第三部分：项目需求分析

### 3.1 功能需求

#### 3.1.1 文档解析功能
- 支持上传Word(.doc/.docx)和PDF(.pdf)文档
- 自动识别题目类型（单选、多选、判断、填空）
- 提取题目内容、选项、答案和解析
- 支持批量解析和导入

#### 3.1.2 题库管理功能
- 查看所有试卷和题目
- 按科目、类型筛选题目
- 搜索题目
- 新建、编辑、删除题目

#### 3.1.3 练习功能
- 按试卷或题型进行练习
- 实时显示答题进度
- 练习结束后显示成绩和解析

#### 3.1.4 错题本功能
- 自动记录错题
- 按错误次数或时间排序
- 查看错题解析
- 从错题本中移除题目
- 清空错题本

### 3.2 非功能需求

#### 3.2.1 性能需求
- 文档解析时间不超过30秒
- 题库加载时间不超过2秒
- 练习时题目切换流畅

#### 3.2.2 可用性需求
- 用户界面简洁直观
- 操作流程清晰，易于上手
- 支持夜间模式
- 适配多种屏幕尺寸

#### 3.2.3 可靠性需求
- 数据持久化存储
- 支持数据备份和恢复
- 异常情况友好提示

## 第四部分：系统设计

### 4.1 系统架构

```
┌─────────────────────────────────────────────────────────┐
│                     应用层 (UI)                         │
├─────────────────┬─────────────────┬─────────────────────┤
│  文档上传模块   │  题库管理模块   │   练习与错题模块    │
└─────────────────┴─────────────────┴─────────────────────┘
                            │
┌─────────────────────────────────────────────────────────┐
│                     业务逻辑层                          │
├─────────────────┬─────────────────┬─────────────────────┤
│  文档解析服务   │  数据管理服务   │   练习管理服务      │
└─────────────────┴─────────────────┴─────────────────────┘
                            │
┌─────────────────────────────────────────────────────────┐
│                     数据访问层                          │
├─────────────────┬─────────────────┬─────────────────────┤
│  百度OCR API    │  SQLite数据库   │   文件系统          │
└─────────────────┴─────────────────┴─────────────────────┘
```

### 4.2 模块设计

#### 4.2.1 文档上传模块
- 提供文件选择界面
- 支持Word和PDF格式
- 调用文档解析服务

#### 4.2.2 文档解析服务
- 调用百度OCR API解析文档
- 识别题目类型和结构
- 生成结构化题目数据

#### 4.2.3 题库管理模块
- 展示试卷和题目列表
- 支持题目搜索和筛选
- 提供题目编辑功能

#### 4.2.4 练习与错题模块
- 提供练习界面
- 记录答题结果
- 管理错题本

#### 4.2.5 数据管理服务
- 数据库CRUD操作
- 数据完整性维护
- 事务管理

### 4.3 核心流程图

#### 4.3.1 文档解析流程
```
开始 → 选择文档 → 验证文件格式 → 调用OCR解析 → 识别题目结构 → 生成题目数据 → 保存到数据库 → 显示解析结果 → 结束
```

#### 4.3.2 练习流程
```
开始 → 选择练习模式 → 加载题目 → 开始答题 → 提交答案 → 显示成绩和解析 → 记录错题 → 结束
```

## 第五部分：数据库设计

### 5.1 数据库结构

#### 5.1.1 试卷表 (exam_paper)
| 字段名 | 数据类型 | 约束 | 描述 |
|--------|----------|------|------|
| paper_id | TEXT | PRIMARY KEY | 试卷ID |
| title | TEXT | NOT NULL | 试卷标题 |
| source_file | TEXT | | 源文件名称 |
| create_time | INTEGER | NOT NULL | 创建时间 |

#### 5.1.2 题目表 (question)
| 字段名 | 数据类型 | 约束 | 描述 |
|--------|----------|------|------|
| question_id | TEXT | PRIMARY KEY | 题目ID |
| paper_id_fk | TEXT | FOREIGN KEY | 所属试卷ID |
| type | TEXT | NOT NULL | 题目类型 |
| content | TEXT | NOT NULL | 题目内容 |
| options | TEXT | | 选项（JSON格式） |
| answers | TEXT | NOT NULL | 答案（JSON格式） |
| analysis | TEXT | | 解析 |

#### 5.1.3 错题表 (wrong_questions)
| 字段名 | 数据类型 | 约束 | 描述 |
|--------|----------|------|------|
| wrong_id | INTEGER | PRIMARY KEY AUTOINCREMENT | 错题记录ID |
| question_id | TEXT | NOT NULL | 题目ID |
| paper_id_fk | TEXT | FOREIGN KEY | 所属试卷ID |
| type | TEXT | NOT NULL | 题目类型 |
| content | TEXT | NOT NULL | 题目内容 |
| options | TEXT | | 选项（JSON格式） |
| answers | TEXT | NOT NULL | 答案（JSON格式） |
| analysis | TEXT | | 解析 |
| wrong_time | INTEGER | NOT NULL | 错误时间 |
| wrong_count | INTEGER | NOT NULL DEFAULT 1 | 错误次数 |

### 5.2 关系图
```
┌─────────────────┐        ┌─────────────────┐
│   exam_paper    │        │   question      │
├─────────────────┤        ├─────────────────┤
│ paper_id (PK)   │───┐    │ question_id (PK)│
│ title           │   │    │ paper_id_fk (FK)│
│ source_file     │   └───▶│ type            │
│ create_time     │        │ content         │
└─────────────────┘        │ options         │
                           │ answers         │
                           │ analysis        │
                           └─────────────────┘
                                  │
                                  ▼
                           ┌─────────────────┐
                           │ wrong_questions │
                           ├─────────────────┤
                           │ wrong_id (PK)   │
                           │ question_id     │
                           │ paper_id_fk (FK)│
                           │ type            │
                           │ content         │
                           │ options         │
                           │ answers         │
                           │ analysis        │
                           │ wrong_time      │
                           │ wrong_count     │
                           └─────────────────┘
```

## 第六部分：项目实现

### 6.1 核心功能实现

#### 6.1.1 文档解析功能
```java
// 文档解析核心代码 (MainActivity.java:151-176)
private void parseDocument(Uri fileUri, String fileName, String fileType) {
    progressDialog.show();
    progressDialog.setMessage("正在解析文档...");

    new Thread(() -> {
        try {
            List<Question> questions = new ArrayList<>();
            // 使用百度OCR解析文档
            questions = BaiduOCRDocumentParser.parseDocument(MainActivity.this, fileUri, fileType, fileName);

            List<Question> finalQuestions = questions;
            runOnUiThread(() -> {
                progressDialog.dismiss();
                handleParseResult(finalQuestions, fileName);
            });
        } catch (Exception e) {
            Log.e("MainActivity", "处理文件失败", e);
            runOnUiThread(() -> {
                progressDialog.dismiss();
                Toast.makeText(MainActivity.this, "文件处理失败: " + e.getMessage(), Toast.LENGTH_LONG).show();
            });
        }
    }).start();
}
```

#### 6.1.2 题库管理功能
```java
// 保存试卷到数据库 (DatabaseHelper.java:304-325)
public long saveExamPaper(ExamPaper examPaper) {
    SQLiteDatabase db = this.getWritableDatabase();
    ContentValues values = new ContentValues();

    values.put(COLUMN_PAPER_ID, examPaper.getId());
    values.put(COLUMN_TITLE, examPaper.getTitle());
    values.put(COLUMN_SOURCE_FILE, examPaper.getSourceFile());
    values.put(COLUMN_CREATE_TIME, examPaper.getCreateTime());

    long result = db.insert(TABLE_EXAM_PAPER, null, values);

    // 保存题目
    if (result != -1 && examPaper.getQuestions() != null) {
        for (Question question : examPaper.getQuestions()) {
            saveQuestion(question, examPaper.getId());
        }
    }

    db.close();
    return result;
}
```

#### 6.1.3 错题本功能
```java
// 添加错题 (DatabaseHelper.java:223-274)
public long addWrongQuestion(Question question, String paperId) {
    SQLiteDatabase db = this.getWritableDatabase();
    long result = -1;

    try {
        // 检查是否已经存在相同的错题
        String checkQuery = "SELECT * FROM " + TABLE_WRONG_QUESTIONS +
                " WHERE " + COLUMN_QUESTION_ID + " = ?";
        Cursor cursor = db.rawQuery(checkQuery, new String[]{question.getId()});

        if (cursor != null && cursor.moveToFirst()) {
            // 如果已存在，更新错误次数和时间
            int wrongCountIndex = cursor.getColumnIndex(COLUMN_WRONG_COUNT);
            int wrongCount = 1;
            if (wrongCountIndex != -1) {
                wrongCount = cursor.getInt(wrongCountIndex) + 1;
            }
            cursor.close();

            ContentValues values = new ContentValues();
            values.put(COLUMN_WRONG_TIME, System.currentTimeMillis());
            values.put(COLUMN_WRONG_COUNT, wrongCount);

            result = db.update(TABLE_WRONG_QUESTIONS, values,
                    COLUMN_QUESTION_ID + " = ?", new String[]{question.getId()});
        } else {
            if (cursor != null) {
                cursor.close();
            }

            // 如果不存在，插入新记录
            ContentValues values = new ContentValues();
            values.put(COLUMN_QUESTION_ID, question.getId() != null ? question.getId() : "");
            values.put(COLUMN_PAPER_ID_FK, paperId != null ? paperId : "");
            values.put(COLUMN_TYPE, question.getType() != null ? question.getType() : "single_choice");
            values.put(COLUMN_CONTENT, question.getContent() != null ? question.getContent() : "");
            values.put(COLUMN_OPTIONS, listToString(question.getOptions()));
            values.put(COLUMN_ANSWERS, listToString(question.getAnswers()));
            values.put(COLUMN_ANALYSIS, question.getAnalysis() != null ? question.getAnalysis() : "");
            values.put(COLUMN_WRONG_TIME, System.currentTimeMillis());
            values.put(COLUMN_WRONG_COUNT, 1);

            result = db.insert(TABLE_WRONG_QUESTIONS, null, values);
        }
    } catch (Exception e) {
        Log.e("DatabaseHelper", "保存错题时发生异常: " + e.getMessage(), e);
    } finally {
        db.close();
    }

    return result;
}
```

### 6.2 主要界面实现

#### 6.2.1 主界面 (MainActivity)
- 提供文档上传入口
- 题库管理入口
- 错题本入口
- 新建试题入口

#### 6.2.2 文档上传界面
- 文件选择功能
- 解析进度显示
- 解析结果统计

#### 6.2.3 题库界面
- 试卷列表展示
- 题目筛选功能
- 搜索功能

#### 6.2.4 练习界面
- 题目展示
- 选项选择
- 答题进度显示
- 结果分析

#### 6.2.5 错题本界面
- 错题列表
- 按错误次数排序
- 错题详情查看

## 第七部分：项目总结

### 7.1 项目成果

#### 7.1.1 功能实现情况
- ✅ 文档上传和解析功能
- ✅ 题库管理功能
- ✅ 多种题型支持（单选、多选、判断、填空）
- ✅ 练习功能
- ✅ 智能错题本
- ✅ 友好的用户界面

#### 7.1.2 技术亮点
- 使用百度OCR API实现高效文档解析
- 结构化数据库设计，支持多种题型
- 智能错题管理，提高学习效率
- 响应式UI设计，适配多种设备

### 7.2 项目价值

#### 7.2.1 教育价值
- 简化题库创建流程，节省教师时间
- 提供智能错题本，帮助学生针对性复习
- 支持多种题型，满足不同学科需求

#### 7.2.2 商业价值
- 可作为教育应用的核心功能模块
- 支持定制化开发，满足不同教育机构需求
- 具备良好的扩展性，可添加更多功能

### 7.3 后续改进方向

1. **功能扩展**
   - 添加在线同步功能，支持多设备数据同步
   - 增加题目分享功能，支持用户间题目共享
   - 实现智能组卷功能，根据用户需求自动生成试卷

2. **性能优化**
   - 优化文档解析速度
   - 提高数据库查询效率
   - 减少应用内存占用

3. **用户体验改进**
   - 添加夜间模式
   - 支持更多主题选择
   - 优化操作流程，提高易用性

4. **兼容性改进**
   - 支持更多文档格式
   - 适配更多Android版本
   - 优化平板设备体验

### 7.4 项目展望

刷题宝作为一款智能题库管理系统，具有广阔的应用前景。随着教育信息化的发展，越来越多的教育机构和学生需要高效的题库管理工具。刷题宝通过简化题库创建流程、提供智能错题管理功能，能够有效提高教学和学习效率。

未来，我们将继续改进和完善刷题宝的功能，使其成为一款更加智能、高效、易用的教育工具，为教育事业做出贡献。

## 附录

### 安装说明
1. 克隆项目到本地
2. 使用Android Studio打开项目
3. 连接Android设备或启动模拟器
4. 点击运行按钮，安装应用

### 使用说明
1. **上传文档**：点击主界面的"上传文档"按钮，选择Word或PDF文档
2. **查看题库**：点击主界面的"题库"按钮，查看所有试卷和题目
3. **练习**：在题库中选择试卷，开始练习
4. **查看错题**：点击主界面的"错题本"按钮，查看和管理错题
5. **新建试题**：点击主界面的"新建试题"按钮，手动创建题目

### 联系方式
- 项目地址：[GitHub Repository]
- 开发者：[Your Name]
- 邮箱：[your.email@example.com]

---

**版权所有 © 2023 刷题宝团队**