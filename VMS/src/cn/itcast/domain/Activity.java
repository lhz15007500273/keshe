package cn.itcast.domain;

import java.util.Date;

public class Activity {
    private Integer id;               // 活动ID
    private String name;              // 活动名称
    private String organization;      // 所属机构
    private String theme;             // 活动主题
    private Date date;                // 活动时间
    private Integer count;            // 所需人数
    private Integer rcount;           // 报名人数
    private Integer time;             // 活动时长（义工时）

    // 构造方法：用于初始化对象
    public Activity(Integer id, String name, String organization, String theme,
                    Integer count, Integer rcount, Date date, Integer time) {
        this.id = id;
        this.name = name;
        this.organization = organization;
        this.theme = theme;
        this.count = count;
        this.rcount = rcount;
        this.date = date;
        this.time = time;
    }

    // 无参构造方法：方便使用JavaBean规范
    public Activity() {}

    // Getter 和 Setter 方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getOrganization() {
        return organization;
    }

    public void setOrganization(String organization) {
        this.organization = organization;
    }

    public String getTheme() {
        return theme;
    }

    public void setTheme(String theme) {
        this.theme = theme;
    }

    public Integer getCount() {
        return count;
    }

    public void setCount(Integer count) {
        this.count = count;
    }

    public Integer getRcount() {
        return rcount;
    }

    public void setRcount(Integer rcount) {
        this.rcount = rcount;
    }

    public Date getDate() {
        return date;
    }

    public void setDate(Date date) {
        this.date = date;
    }

    public Integer getTime() {
        return time;
    }

    public void setTime(Integer time) {
        this.time = time;
    }

    // 重写 toString() 方法：便于调试时查看对象信息
    @Override
    public String toString() {
        return "Activity{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", organization='" + organization + '\'' +
                ", theme='" + theme + '\'' +
                ", count=" + count +
                ", rcount=" + rcount +
                ", date=" + date +
                ", time=" + time +
                '}';
    }

    public void add(Activity activity) {
    }
}
