package cn.itcast.domain;

public class Signup {
    private int activityId;
    private String username;
    private String realname;
    private String organization;
    private String phone;
    private String status;

    // 构造函数
    public Signup(int activityId, String username, String realname, String organization, String phone, String status) {
        this.activityId = activityId;
        this.username = username;
        this.realname = realname;
        this.organization = organization;
        this.phone = phone;
        this.status = status;
    }

    public Signup() {

    }

    // Getters 和 Setters
    public int getActivityId() {
        return activityId;
    }

    public void setActivityId(int activityId) {
        this.activityId = activityId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getRealname() {
        return realname;
    }

    public void setRealname(String realname) {
        this.realname = realname;
    }

    public String getOrganization() {
        return organization;
    }

    public void setOrganization(String organization) {
        this.organization = organization;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
