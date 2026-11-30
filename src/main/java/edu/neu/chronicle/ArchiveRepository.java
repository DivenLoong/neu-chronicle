package edu.neu.chronicle;

import java.util.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
class ArchiveRepository {
    static final Map<String,String> KINDS = Map.of(
        "event","事件","person","人物","place","历史地点","phase","历史阶段",
        "artifact","展品","achievement","成果","image","影像","hall","展厅");
    static final String CONTENT = """
        SELECT c.*, m.title AS media_title, m.filename, m.thumbnail, m.credit, m.license_label, m.display_year,
          a.url AS media_url, m.width_px, m.height_px
        FROM content c LEFT JOIN media m ON c.media_id=m.id
        LEFT JOIN historical_source a ON m.source_id=a.id
        """;

    private final JdbcTemplate db;

    ArchiveRepository(JdbcTemplate db) { this.db = db; }

    JdbcTemplate database() { return db; }

    List<Map<String,Object>> list(String kind, String query, String category, Integer year, String phase) {
        var sql = new StringBuilder(CONTENT).append(" WHERE c.published=TRUE");
        var args = new ArrayList<Object>();
        if (kind != null) { sql.append(" AND c.kind=?"); args.add(kind); }
        if (category != null && !category.isBlank()) { sql.append(" AND c.category=?"); args.add(category); }
        if (year != null) { sql.append(" AND c.sort_year=?"); args.add(year); }
        if (phase != null && !phase.isBlank()) {
            sql.append(" AND EXISTS (SELECT 1 FROM relation r JOIN content p ON p.id=r.to_id WHERE r.from_id=c.id AND p.slug=? AND p.kind='phase' AND p.published=TRUE)");
            args.add(phase);
        }
        if (query != null && !query.isBlank()) {
            String term = query.strip().toLowerCase(Locale.ROOT);
            if (term.length() > 80) term = term.substring(0,80);
            sql.append("""
                AND (LOCATE(?,LOWER(c.title))>0 OR LOCATE(?,LOWER(c.body))>0 OR LOCATE(?,LOWER(c.date_label))>0 OR EXISTS
              (SELECT 1 FROM story_section t WHERE t.content_id=c.id AND (LOCATE(?,LOWER(t.heading))>0 OR LOCATE(?,LOWER(t.body))>0)))
                """);
            for (int i=0;i<5;i++) args.add(term);
        }
        sql.append(" ORDER BY c.sort_year, c.id");
        if (!"image".equals(kind)) sql.append(" LIMIT 120");
        return db.queryForList(sql.toString(), args.toArray());
    }

    List<Map<String,Object>> list(String kind) { return list(kind,null,null,null,null); }

    List<String> categories(String kind) {
        return db.queryForList("SELECT DISTINCT category FROM content WHERE kind=? AND published=TRUE ORDER BY category",String.class,kind);
    }

    Optional<Map<String,Object>> find(String slug) {
        return db.queryForList(CONTENT+" WHERE c.published=TRUE AND c.slug=?",slug).stream().findFirst();
    }

    List<Map<String,Object>> related(long id) {
        return db.queryForList("""
            SELECT c.slug,c.kind,c.title,c.date_label,c.sort_year,r.label,s.url AS evidence_url
            FROM relation r JOIN content c ON c.id=CASE WHEN r.from_id=? THEN r.to_id ELSE r.from_id END
            JOIN historical_source s ON s.id=r.source_id
            WHERE (r.from_id=? OR r.to_id=?) AND c.published=TRUE
            ORDER BY c.kind,c.sort_year,r.id
            """,id,id,id);
    }

    List<Map<String,Object>> sources(long id) {
        return db.queryForList("""
            SELECT s.* FROM historical_source s JOIN content_source p ON p.source_id=s.id
            WHERE p.content_id=? ORDER BY s.title
            """,id);
    }

    List<Map<String,Object>> chapters(long id) {
        return db.queryForList(CONTENT+"""
            JOIN hall_section h ON h.item_id=c.id
            WHERE h.hall_id=? AND c.published=TRUE ORDER BY h.ordinal_no
            """,id);
    }

    List<Map<String,Object>> sections(long id) {
        var rows = db.queryForList("""
            SELECT t.*,s.title AS source_title,s.url AS source_url,
              m.title AS media_title,m.filename,m.thumbnail,m.credit,m.width_px,m.height_px,m.license_label,m.display_year,
              src.url AS media_url
            FROM story_section t JOIN historical_source s ON s.id=t.source_id
            LEFT JOIN media m ON m.id=t.media_id LEFT JOIN historical_source src ON m.source_id=src.id
            WHERE t.content_id=? ORDER BY t.ordinal_no
            """,id);
        for (var row : rows) {
            String body = (String) row.get("body");
            row.put("paragraphs", Arrays.asList(body.split("\\R\\h*\\R")));
        }
        return rows;
    }

    List<Map<String,Object>> campus(String campus,String season) {
        return db.queryForList(CONTENT+"""
            JOIN campus_photo p ON p.content_id=c.id
            WHERE c.published=TRUE AND c.kind='image' AND (?='' OR p.campus=?) AND (?='' OR p.season=?)
            ORDER BY c.id DESC
            """,campus,campus,season,season);
    }

    List<Map<String,Object>> eventPeople() {
        return db.queryForList("""
            SELECT e.slug AS event_slug,p.slug,p.title FROM relation r
            JOIN content e ON e.id=CASE WHEN r.from_id IN (SELECT id FROM content WHERE kind='event') THEN r.from_id ELSE r.to_id END
            JOIN content p ON p.id=CASE WHEN e.id=r.from_id THEN r.to_id ELSE r.from_id END
            WHERE e.kind='event' AND p.kind='person' AND e.published=TRUE AND p.published=TRUE
            ORDER BY e.sort_year,p.title
            """);
    }

    List<Map<String,Object>> publicRemarks(long id) {
        return db.queryForList("""
            SELECT r.id,r.body,r.created_at,m.nickname,m.demo_account FROM remark r JOIN member m ON r.member_id=m.id
            WHERE r.content_id=? AND r.moderation='APPROVED'
            ORDER BY r.created_at DESC,r.id DESC LIMIT 40
            """, id);
    }

    List<Map<String,Object>> recentPublicRemarks() {
        return db.queryForList("""
            SELECT r.body,r.created_at,m.nickname,m.demo_account,c.slug,c.title FROM remark r
            JOIN member m ON r.member_id=m.id JOIN content c ON r.content_id=c.id
            WHERE c.published=TRUE AND r.moderation='APPROVED'
            ORDER BY r.created_at DESC,r.id DESC LIMIT 3
            """);
    }

    Map<String,Object> graph() {
        var nodes = db.queryForList("""
            SELECT c.id,c.slug,c.title,c.kind,c.date_label,c.body
            FROM content c
            WHERE c.published=TRUE AND c.kind <> 'hall' ORDER BY c.id LIMIT 350
            """);
        var ids = new HashSet<Object>();
        nodes.forEach(x -> ids.add(x.get("id")));
        var edges = db.queryForList("""
            SELECT r.from_id,r.to_id,r.label,s.title AS source_title,s.url AS source_url
            FROM relation r JOIN historical_source s ON r.source_id=s.id ORDER BY r.id
            """).stream().filter(e->ids.contains(e.get("from_id")) && ids.contains(e.get("to_id"))).toList();
        return Map.of("nodes",nodes,"edges",edges,"kinds",KINDS);
    }
}




