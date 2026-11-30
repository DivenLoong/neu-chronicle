package edu.neu.chronicle;

import java.util.List;
import java.util.Map;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
class VisitorService {
    private final JdbcTemplate db;
    VisitorService(JdbcTemplate db) { this.db=db; }

    List<Map<String,Object>> favorites(long member, String kind, Long album) {
        return db.queryForList(ArchiveRepository.CONTENT+"""
            JOIN favorite f ON f.content_id=c.id WHERE f.member_id=? AND c.published=TRUE
            """+(kind.isBlank()?"":" AND c.kind=?")+(album==null?"":"""
              AND EXISTS (SELECT 1 FROM album_item a WHERE a.member_id=f.member_id AND a.content_id=c.id AND a.album_id=?)
            """)+" ORDER BY f.created_at DESC,c.id DESC", parameters(member,kind,album));
    }
    private Object[] parameters(long id,String kind,Long album) {
        if (kind.isBlank()) return album==null ? new Object[]{id} : new Object[]{id,album};
        return album==null ? new Object[]{id,kind} : new Object[]{id,kind,album};
    }
    long favoriteCount(long member) {
        return db.queryForObject("SELECT COUNT(*) FROM favorite f JOIN content c ON c.id=f.content_id WHERE f.member_id=? AND c.published=TRUE",Long.class,member);
    }

    List<Map<String,Object>> albums(long member) {
        return db.queryForList("""
            SELECT a.id,a.title,
              (SELECT COUNT(*) FROM album_item i JOIN content c ON c.id=i.content_id WHERE i.album_id=a.id AND c.published=TRUE) AS item_count,
              (SELECT m.thumbnail FROM album_item i JOIN content c ON c.id=i.content_id JOIN media m ON m.id=c.media_id
                 WHERE i.album_id=a.id AND c.published=TRUE ORDER BY c.id DESC LIMIT 1) AS cover
            FROM visitor_album a WHERE a.member_id=? ORDER BY a.id DESC
            """,member);
    }
    void createAlbum(long member,String title) {
        String clean=AccountService.bounded(title,1,64,"收藏夹名称须为 1–64 个字符。");
        try { db.update("INSERT INTO visitor_album(member_id,title) VALUES(?,?)",member,clean); }
        catch (DuplicateKeyException ex) { throw new IllegalArgumentException("已有同名收藏夹。"); }
    }
    void renameAlbum(long member,long album,String title) {
        String clean=AccountService.bounded(title,1,64,"收藏夹名称须为 1–64 个字符。");
        try {
            if (db.update("UPDATE visitor_album SET title=? WHERE id=? AND member_id=?",clean,album,member)==0)
                throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        } catch(DuplicateKeyException ex) { throw new IllegalArgumentException("已有同名收藏夹。"); }
    }
    void assign(long member,long album,long item,boolean selected) {
        if (selected) {
            try {
                int n=db.update("""
                    INSERT INTO album_item(album_id,member_id,content_id)
                    SELECT a.id,f.member_id,f.content_id FROM visitor_album a JOIN favorite f ON f.member_id=a.member_id
                    WHERE a.id=? AND a.member_id=? AND f.content_id=?
                    """,album,member,item);
                if(n==0) throw new ResponseStatusException(HttpStatus.NOT_FOUND);
            } catch(DuplicateKeyException alreadyAssigned) { /* Idempotent. */ }
        } else db.update("DELETE FROM album_item WHERE album_id=? AND member_id=? AND content_id=?",album,member,item);
    }
    void removeAlbum(long member,long album) {
        if (db.update("DELETE FROM visitor_album WHERE id=? AND member_id=?",album,member)==0)
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
    }
    void viewed(long member,long item) {
        if (db.update("UPDATE visitor_history SET viewed_at=CURRENT_TIMESTAMP WHERE member_id=? AND content_id=?",member,item)==0) {
            try { db.update("INSERT INTO visitor_history(member_id,content_id) VALUES(?,?)",member,item); }
            catch(DuplicateKeyException concurrentView) { /* The first visit was saved concurrently. */ }
        }
    }
    List<Map<String,Object>> recent(long member) {
        return db.queryForList("""
            SELECT c.slug,c.title,c.kind,v.viewed_at
            FROM visitor_history v JOIN content c ON c.id=v.content_id
            WHERE v.member_id=? AND c.published=TRUE ORDER BY v.viewed_at DESC,c.id DESC LIMIT 15
            """,member);
    }
    void clearHistory(long member) { db.update("DELETE FROM visitor_history WHERE member_id=?",member); }
}

