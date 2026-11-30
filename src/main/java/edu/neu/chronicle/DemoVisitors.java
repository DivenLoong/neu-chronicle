package edu.neu.chronicle;

import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.IOException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
class DemoVisitors implements ApplicationRunner {
    private record Note(String slug, String body, String status) {}
    private record Visitor(String username, String nickname, String historyAlbum, String imageAlbum,
                           List<String> stories, List<String> photos, List<String> explored, List<Note> notes) {}

    private static final List<Visitor> VISITORS = List.of(
        new Visitor("neu_demo_beiling", "许嘉宁", "奉天开学", "北陵旧照片",
            List.of("founding", "beiling", "wang-yongjiang"),
            List.of("image-foundation", "image-beiling-gate-1925"),
            List.of("proposal", "dananguan", "beiling-start"),
            List.of(new Note("founding", "原来文法和理工起初在不同地点上课。我顺着北陵旧址和奠基照片读了一遍，才把开课和建校舍这两件事分清。", "APPROVED"),
                    new Note("image-beiling-gate-1925", "这张校门照片和奠基合影放在一起看挺有意思，远景能看出早期校园的开阔。", "APPROVED"))),
        new Visitor("neu_demo_santai", "唐知远", "辗转办学路线", "迁徙路上的旧影",
            List.of("santai-move", "santai", "xian-move"),
            List.of("image-santai-gate", "image-santai-group", "image-xian-gate"),
            List.of("kaifeng-office-event", "war-era"),
            List.of(new Note("santai-move", "先读西安和开封，再点进三台，我才看明白这段校史里同时有迁校和分处办学。三台的合影也值得点开看。", "APPROVED"),
                    new Note("image-santai-group", "合影里的站位很整齐。我还想沿着同一份出处看看有没有人物名单。", "PENDING"))),
        new Visitor("neu_demo_nanhu", "周雨桐", "南湖沿革", "从校门走到主楼",
            List.of("nanhu", "nanhu-start", "hanqing"),
            List.of("image-nanhu-old-gate", "image-past-present-main"),
            List.of("image-nanhu-builders", "image-nanhu-facade", "image-nanhu-dorm-restored"),
            List.of(new Note("nanhu", "从今昔对照页过来的。旧照和现照的机位有差异，路的走向倒是能帮我辨认入口。再回来看南湖建设的照片，细节更多了。", "APPROVED"),
                    new Note("image-nanhu-builders", "平时路过教学楼很少想到建设过程。照片里师生和施工现场同框，让这段叙述具体了不少。", "APPROVED"))),
        new Visitor("neu_demo_arch", "沈书言", "建筑学系与师长", "校园建筑参考",
            List.of("architecture", "liang", "lin"),
            List.of("image-nanhu-facade", "image-hunnan-wide"),
            List.of("beiling", "hanqing", "founding"),
            List.of(new Note("architecture", "我先在人物档案看了梁思成和林徽因，再回到建筑学系的页面。把两人的经历和院系开办时间一起读，会更容易理清顺序。", "APPROVED"),
                    new Note("lin", "读完人物页面后想继续查早期建筑课程。我把这个条目先放进了建筑史收藏夹。", "PENDING"))),
        new Visitor("neu_demo_track", "顾晨阳", "刘长春的两段旅程", "旧校门与校园",
            List.of("olympics", "olympic-case", "liu-changchun"),
            List.of("image-beiling-gate-1925", "image-hunnan-entry"),
            List.of("origin-era", "centenary"),
            List.of(new Note("olympic-case", "以前只听过参赛的故事，这次才留意到手提箱这件展品。先看实物介绍，再读人物档案，远行的经历更容易想象。", "APPROVED"),
                    new Note("olympics", "文章把出发、抵达和比赛分开讲，顺着日期读就能看见这趟旅程本身有多长。", "APPROVED"))),
        new Visitor("neu_demo_metals", "韩一川", "从试验到生产", "东北工学院旧影",
            List.of("steel-industrial", "steel-specimen", "rolling"),
            List.of("image-nanhu-metallurgy", "image-nanhu-build"),
            List.of("wang-guodong", "aluminum", "industry-era"),
            List.of(new Note("steel-specimen", "先看样品，再读工业生产那一页，就能明白为什么单块样品和产线上稳定生产要分开讲。适合一起读。", "APPROVED"),
                    new Note("rolling", "我把轧制和连续生产两篇先收藏起来，打算之后配合流程图再读一遍。", "PENDING"))),
        new Visitor("neu_demo_compute", "陈星宇", "东大的计算机研究", "机房与新校区",
            List.of("computer-demo", "neusoft-start", "liu-jiren"),
            List.of("image-software-group8", "image-hunnan-wide"),
            List.of("automation-start", "industrial-control", "future-technology"),
            List.of(new Note("neusoft-start", "比起只记住一个公司名称，我更想知道研究室怎么开始做实际项目。把这篇和早期样机那页连着读，能看到不同阶段各自在解决什么问题。", "APPROVED"),
                    new Note("computer-demo", "这一段读完又去翻了工业自动化条目。两条线索放到时间轴上看，比单记几个年份更容易记住。", "APPROVED"))),
        new Visitor("neu_demo_hunnan", "林予安", "浑南校园笔记", "图书馆旁的秋光",
            List.of("hunnan", "hunnan-start", "centenary"),
            List.of("image-hunnan-library-west", "image-hunnan-library-south", "image-hunnan-survey"),
            List.of("image-hunnan-entry", "image-neu-autumn", "future-technology"),
            List.of(new Note("image-hunnan-library-south", "同一座图书馆，南边的夕照和西侧的树影是两种感觉。我把两张都存了，下次到校园想沿着两侧各走一次。", "APPROVED"),
                    new Note("centenary", "会场照把远处看台也收了进来。我想再对照学校专题里其他角度的记录。", "PENDING")))
    );

    private final JdbcTemplate db;
    private final AccountService accounts;
    private final VisitorService visitors;
    private final ObjectMapper json;
    private final String password;

    DemoVisitors(JdbcTemplate db, AccountService accounts, VisitorService visitors, ObjectMapper json,
                 @Value("${CHRONICLE_DEMO_PASSWORD:}") String password) {
        this.db = db;
        this.accounts = accounts;
        this.visitors = visitors;
        this.json = json;
        this.password = password;
    }

    @Override
    @Transactional
    public void run(ApplicationArguments args) throws IOException {
        if (password.isBlank()) return;

        var profiles = new ArrayList<Visitor>();
        try (var input = new ClassPathResource("demo/visitor-notes.json").getInputStream()) {
            List<Visitor> additional = json.readerForListOf(Visitor.class).readValue(input);
            profiles.addAll(additional);
        }
        profiles.addAll(VISITORS);
        Map<String, Long> catalog = new HashMap<>();
        db.query("SELECT slug,id FROM content WHERE published=TRUE", row -> {
            catalog.put(row.getString("slug"), row.getLong("id"));
        });
        var now = LocalDateTime.now().truncatedTo(ChronoUnit.MINUTES);
        for (int i = 0; i < profiles.size(); i++) {
            var visitor = profiles.get(i);
            if (Boolean.TRUE.equals(db.queryForObject(
                    "SELECT COUNT(*)>0 FROM member WHERE username=?", Boolean.class, visitor.username()))
                    || !accounts.register(visitor.username(), password, visitor.nickname())) continue;
            long member = accounts.id(visitor.username());
            var visit = now.minusDays(i / 2L).minusMinutes(24L + (83L * i) % 360);
            db.update("UPDATE member SET demo_account=TRUE, created_at=? WHERE id=?",
                Timestamp.valueOf(visit.minusDays(12)), member);
            addCollection(member, visitor.historyAlbum(), visitor.stories(), catalog, visit.minusDays(2));
            addCollection(member, visitor.imageAlbum(), visitor.photos(), catalog, visit.minusDays(1));
            var explored = contentIds(visitor.explored(), catalog);
            for (int j = 0; j < explored.size(); j++)
                addVisit(member, explored.get(j), visit.minusMinutes(38L * j));
            for (int j = 0; j < visitor.notes().size(); j++) {
                var note = visitor.notes().get(j);
                Long content = catalog.get(note.slug());
                if (content != null) db.update("""
                    INSERT INTO remark(member_id,content_id,body,moderation,created_at) VALUES(?,?,?,?,?)
                    """, member, content, note.body(), note.status(), Timestamp.valueOf(visit.minusDays(3L * j)));
            }
        }
    }

    private void addCollection(long member, String title, List<String> slugs, Map<String, Long> catalog,
                               LocalDateTime start) {
        var items = contentIds(slugs, catalog);
        if (items.isEmpty()) return;
        visitors.createAlbum(member, title);
        long album = db.queryForObject("SELECT id FROM visitor_album WHERE member_id=? AND title=?", Long.class,
            member, title);
        for (int i = 0; i < items.size(); i++) {
            long content = items.get(i);
            var viewed = start.plusMinutes(21L * i);
            addVisit(member, content, viewed);
            db.update("INSERT INTO favorite(member_id,content_id,created_at) VALUES(?,?,?)",
                member, content, Timestamp.valueOf(viewed.plusMinutes(4)));
            visitors.assign(member, album, content, true);
        }
    }

    private void addVisit(long member, long content, LocalDateTime viewed) {
        db.update("INSERT INTO visitor_history(member_id,content_id,viewed_at) VALUES(?,?,?)",
            member, content, Timestamp.valueOf(viewed));
    }

    private List<Long> contentIds(List<String> slugs, Map<String, Long> catalog) {
        return slugs.stream().filter(catalog::containsKey).map(catalog::get).toList();
    }
}
