<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>更新个人资料</title>
    <link rel="stylesheet" href="https://unpkg.com/element-ui/lib/theme-chalk/index.css">
    <script src="https://unpkg.com/vue@2"></script>
    <script src="https://unpkg.com/element-ui/lib/index.js"></script>
    <link rel="shortcut icon" href="/imgs/favicon.ico" type="image/x-icon"/>
    <style>
        body {
            background-image: url('./imgs/bj.png');
            color: #fff;
        }
        .container {
            width: 60%;
            margin: 0 auto;
        }
        .el-form-item {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }
        .el-form-item label {
            width: 150px;
            font-size: 16px;
            color: black;
            margin-right: 10px;
            text-align: right;
        }
        .kuang {
            background-color: rgba(255, 255, 255, 0.8);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>
<body>
<div id="app" class="container">
    <div class="kuang">
        <el-form @submit.native.prevent="submitForm">
            <el-form-item label="账号">
                <el-input v-model="form.a_number" disabled style="width: 700px;"></el-input>
            </el-form-item>
            <el-form-item label="义工类型">
                <el-select v-model="form.v_type" required style="width: 700px;">
                    <el-option label="本市户籍人员" value="本市户籍人员"></el-option>
                    <el-option label="16周岁以下" value="16周岁以下"></el-option>
                    <el-option label="非江门户籍人士" value="非江门户籍人士"></el-option>
                    <el-option label="港澳台华侨" value="港澳台华侨"></el-option>
                    <el-option label="外籍人士" value="外籍人士"></el-option>
                </el-select>
            </el-form-item>
            <el-form-item label="真实姓名">
                <el-input v-model="form.real_name" required style="width: 700px;"></el-input>
            </el-form-item>
            <el-form-item label="性别">
                <el-select v-model="form.gender" required style="width: 700px;">
                    <el-option label="男" value="男"></el-option>
                    <el-option label="女" value="女"></el-option>
                </el-select>
            </el-form-item>
            <el-form-item label="出生年月">
                <el-date-picker
                        v-model="form.dob"
                        type="date"
                        format="yyyy-MM-dd"
                        value-format="yyyy-MM-dd"
                        placeholder="选择日期"
                        style="width: 700px;">
                </el-date-picker>
            </el-form-item>
            <el-form-item label="民族">
                <el-input v-model="form.ethnicity" style="width: 700px;"></el-input>
            </el-form-item>
            <el-form-item label="证件类型">
                <el-select v-model="form.id_type" style="width: 700px;">
                    <el-option label="身份证" value="身份证"></el-option>
                    <el-option label="港、澳、台证件" value="港、澳、台证件"></el-option>
                    <el-option label="国外及其它" value="国外及其它"></el-option>
                </el-select>
            </el-form-item>
            <el-form-item label="证件号码">
                <el-input v-model="form.id_number" style="width: 700px;"></el-input>
            </el-form-item>
            <el-form-item label="手机号码">
                <el-input v-model="form.phone" style="width: 700px;"></el-input>
            </el-form-item>
            <el-form-item label="电子邮件">
                <el-input type="email" v-model="form.email" style="width: 700px;"></el-input>
            </el-form-item>
            <el-form-item label="居住地址">
                <el-input v-model="form.address" style="width: 700px;"></el-input>
            </el-form-item>
            <el-form-item label="详细地址">
                <el-input v-model="form.residential_address" style="width: 700px;"></el-input>
            </el-form-item>
            <el-form-item label="教育程度">
                <el-select v-model="form.education" style="width: 700px;">
                    <el-option label="高中" value="高中"></el-option>
                    <el-option label="专科" value="专科"></el-option>
                    <el-option label="本科" value="本科"></el-option>
                    <el-option label="硕士" value="硕士"></el-option>
                    <el-option label="博士" value="博士"></el-option>
                    <el-option label="其他" value="其他"></el-option>
                </el-select>
            </el-form-item>
            <el-form-item label="政治面貌">
                <el-input v-model="form.political_status" style="width: 700px;"></el-input>
            </el-form-item>
            <el-form-item style="display: flex; justify-content: space-between;">
                <el-button type="primary" @click="submitForm">保存更新</el-button>
                <el-button @click="cancel">取消</el-button>
            </el-form-item>
        </el-form>
    </div>
</div>

<script>
    new Vue({
        el: '#app',
        data() {
            return {
                form: {
                    a_number: "${a_number}",
                    v_type: "${v_type}",
                    real_name: "${real_name}",
                    gender: "${gender}",
                    dob: "${dob}",
                    ethnicity: "${ethnicity}",
                    id_type: "${id_type}",
                    id_number: "${id_number}",
                    phone: "${phone}",
                    email: "${email}",
                    address: "${address}",
                    residential_address: "${residential_address}",
                    education: "${education}",
                    political_status: "${political_status}"
                }
            };
        },
        methods: {
            submitForm() {
                fetch("${pageContext.request.contextPath}/meUpdateServlet", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-www-form-urlencoded"
                    },
                    body: new URLSearchParams(this.form)
                }).then(response => {
                    if (response.ok) {
                        window.location.href = "${pageContext.request.contextPath}/volunteerInfo";
                    } else {
                        this.$message.error("更新失败，请稍后重试。");
                    }
                }).catch(error => {
                    console.error("请求失败:", error);
                    this.$message.error("更新失败，请稍后重试。");
                });
            },
            cancel() {
                window.location.href = "${pageContext.request.contextPath}/volunteerInfo";
            }
        }
    });
</script>

</body>
</html>
