package dao;

import entity.Video;
import util.JpaUtils;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import java.util.List;

// ====================================================================
// CLASS VIDEODAO CHÍNH (Đã xóa bỏ hàm trùng lặp)
// ====================================================================
public class VideoDao {

    public List<Video> findActiveVideos() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT v FROM Video v WHERE v.active = true ORDER BY v.views DESC";
            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public Video findById(String id) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            return em.find(Video.class, id);
        } finally {
            em.close();
        }
    }

    public List<Video> findAll() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            return em.createQuery("SELECT v FROM Video v", Video.class).getResultList();
        } finally {
            em.close();
        }
    }

    public void create(Video video) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(video);
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void update(Video video) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(video);
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void delete(String id) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            Video video = em.find(Video.class, id);
            if (video != null) {
                em.remove(video);
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    /**
     * Hàm lấy dữ liệu báo cáo thống kê lượt thích video
     * Đã chuẩn hóa duy nhất 1 hàm, không bị trùng lặp
     */
    public List<FavoriteReport> getFavoriteReports() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT new dao.FavoriteReport(f.video.id, f.video.title, COUNT(f.id), MIN(f.likeDate), MAX(f.likeDate)) " +
                    "FROM Favorite f GROUP BY f.video.id, f.video.title";
            TypedQuery<FavoriteReport> query = em.createQuery(jpql, FavoriteReport.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
}