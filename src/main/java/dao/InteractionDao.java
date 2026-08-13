package dao;

import entity.Favorite;
import entity.User;
import entity.Video;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import util.JpaUtils;

import java.util.Date;
import java.util.List;

public class InteractionDao {

    // 1. Hàm tìm bản ghi Favorite theo userId và videoId
    public Favorite findFavorite(String userId, String videoId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT f FROM Favorite f WHERE f.user.id = :userId AND f.video.id = :videoId";
            TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
            query.setParameter("userId", userId);
            query.setParameter("videoId", videoId);
            List<Favorite> list = query.getResultList();
            return list.isEmpty() ? null : list.get(0);
        } finally {
            em.close();
        }
    }

    // 2. HÀM MỚI: Lấy danh sách phim yêu thích của người dùng
    public List<Favorite> findFavoritesByUser(String userId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            // Lấy tất cả bản ghi Favorite nơi user.id khớp với userId
            String jpql = "SELECT f FROM Favorite f WHERE f.user.id = :userId";
            TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    // 3. HÀM ĐẾM SỐ LƯỢT THÍCH CỦA MỘT VIDEO
    public long countLikeByVideoId(String videoId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT COUNT(f) FROM Favorite f WHERE f.video.id = :videoId";
            TypedQuery<Long> query = em.createQuery(jpql, Long.class);
            query.setParameter("videoId", videoId);
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }

    // 4. HÀM XỬ LÝ BẤM THÍCH / BỎ THÍCH
    public void toggleLike(String userId, String videoId) {
        EntityManager em = JpaUtils.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();

            Favorite fav = findFavorite(userId, videoId);

            if (fav == null) {
                fav = new Favorite();
                fav.setUser(em.find(User.class, userId));
                fav.setVideo(em.find(Video.class, videoId));
                fav.setLikeDate(new Date());
                em.persist(fav);
            } else {
                String deleteJpql = "DELETE FROM Favorite f WHERE f.user.id = :userId AND f.video.id = :videoId";
                em.createQuery(deleteJpql)
                        .setParameter("userId", userId)
                        .setParameter("videoId", videoId)
                        .executeUpdate();
            }

            trans.commit();
        } catch (Exception e) {
            if (trans.isActive()) {
                trans.rollback();
            }
            e.printStackTrace();
        } finally {
            em.close();
        }
    }
}