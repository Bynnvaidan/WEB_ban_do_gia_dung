package dao;

import java.util.Date;

public class FavoriteReport {
    private String videoid; // Đổi thành chữ thường hoàn toàn
    private String title;
    private long likeCount;
    private Date oldestDate;
    private Date newestDate;

    public FavoriteReport() {}

    // Sửa tham số trong Constructor
    public FavoriteReport(String videoid, String title, long likeCount, Date oldestDate, Date newestDate) {
        this.videoid = videoid;
        this.title = title;
        this.likeCount = likeCount;
        this.oldestDate = oldestDate;
        this.newestDate = newestDate;
    }

    // Sửa Getter/Setter thành chữ thường
    public String getVideoid() { return videoid; }
    public void setVideoid(String videoid) { this.videoid = videoid; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public long getLikeCount() { return likeCount; }
    public void setLikeCount(long likeCount) { this.likeCount = likeCount; }

    public Date getOldestDate() { return oldestDate; }
    public void setOldestDate(Date oldestDate) { this.oldestDate = oldestDate; }

    public Date getNewestDate() { return newestDate; }
    public void setNewestDate(Date newestDate) { this.newestDate = newestDate; }
}