package edu.neu.chronicle;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.web.servlet.MockMvc;

import static org.hamcrest.Matchers.containsString;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest(properties = {
    "spring.datasource.url=jdbc:h2:mem:chronicle_tests;MODE=MySQL;DATABASE_TO_LOWER=TRUE;DB_CLOSE_DELAY=-1",
    "chronicle.admin.username=admin_for_test", "chronicle.admin.password=Demo!Password123"
})
@AutoConfigureMockMvc
class ChronicleIntegrationTest {
    @Autowired MockMvc mvc;
    @Autowired JdbcTemplate db;
    @Autowired AccountService accounts;

    @Test
    void renderedPublicPagesContainArchiveData() throws Exception {
        String[][] pages={
            {"/","时光东大"},{"/timeline?year=1932","洛杉矶"},{"/people","张学良"},
            {"/archive","北陵校舍奠基"},{"/events","东北大学创建"},{"/places","三台"},
            {"/halls","百年肇始"},{"/story/on-the-road","办学"},{"/story/image-south-fountain","喷泉"},
            {"/sources","东北大学章程"},{"/graph","校史关系图谱"},{"/login","登录"},{"/register","创建账户"}
        };
        for (var pair:pages)
            mvc.perform(get(pair[0])).andExpect(status().isOk())
                .andExpect(content().string(containsString(pair[1])));
        mvc.perform(get("/story/absent")).andExpect(status().isNotFound());
    }

    @Test
    void galleriesSearchSectionsAndFilterSeason() throws Exception {
        mvc.perform(get("/campus").param("season","winter")).andExpect(status().isOk())
            .andExpect(content().string(containsString("雪落校园石灯")))
            .andExpect(content().string(org.hamcrest.Matchers.not(containsString("银杏与秋日步道"))));
        mvc.perform(get("/search").param("q","奠基石").param("kind","event"))
            .andExpect(status().isOk()).andExpect(content().string(containsString("在西安设置办学点")));
        mvc.perform(get("/story/research-stories")).andExpect(status().isOk())
            .andExpect(content().string(containsString("轧制与连轧自动化")));
        assertEquals(6,db.queryForObject("SELECT COUNT(*) FROM content WHERE kind='hall' AND published=TRUE",Integer.class));
    }

    @Test
    void albumMembershipIsIsolatedAndUnsaveCascades() throws Exception {
        accounts.register("album_reader","Demo!Password123","藏品读者");
        accounts.register("album_outside","Demo!Password123","另一藏品读者");
        var owner=user("album_reader").roles("USER");
        var stranger=user("album_outside").roles("USER");
        long member=accounts.id("album_reader");
        mvc.perform(post("/account/albums").with(owner).with(csrf()).param("title","江山旧影"))
            .andExpect(status().is3xxRedirection());
        long album=db.queryForObject("SELECT id FROM visitor_album WHERE member_id=?",Long.class,member);
        mvc.perform(get("/account").with(stranger).param("album",Long.toString(album))).andExpect(status().isNotFound());
        for(var u:java.util.List.of(owner,stranger)) mvc.perform(post("/api/me/favorites/founding").with(u).with(csrf()).param("selected","true")).andExpect(status().isOk());
        var endpoint="/account/album-items/founding";
        mvc.perform(post(endpoint).with(stranger).with(csrf()).param("album",Long.toString(album)).param("selected","true"))
            .andExpect(status().isNotFound());
        mvc.perform(post(endpoint).with(owner).with(csrf()).param("album",Long.toString(album)).param("selected","true"))
            .andExpect(status().is3xxRedirection());
        mvc.perform(get("/account").with(owner).param("album",Long.toString(album)))
            .andExpect(status().isOk()).andExpect(content().string(containsString("东北大学创建")));
        mvc.perform(get("/story/founding").with(owner)).andExpect(status().isOk());
        assertEquals(1,db.queryForObject("SELECT COUNT(*) FROM visitor_history WHERE member_id=?",Integer.class,member));
        mvc.perform(post("/api/me/favorites/founding").with(owner).with(csrf()).param("selected","false")).andExpect(status().isOk());
        assertEquals(0,db.queryForObject("SELECT COUNT(*) FROM album_item WHERE album_id=?",Integer.class,album));
    }

    @Test
    void administratorCanDisableExistingVisitorSessionAndRestoreAccess() throws Exception {
        accounts.register("status_reader","Demo!Password123","账户状态测试");
        long id=accounts.id("status_reader");
        var admin=user("admin_for_test").roles("ADMIN");
        var reader=user("status_reader").roles("USER");
        var statusUrl="/admin/members/"+id+"/status";
        mvc.perform(post(statusUrl).with(reader).with(csrf()).param("enabled","false")).andExpect(status().isForbidden());
        mvc.perform(post(statusUrl).with(admin).with(csrf()).param("enabled","false")).andExpect(status().is3xxRedirection());
        mvc.perform(get("/account").with(reader)).andExpect(status().is3xxRedirection()).andExpect(redirectedUrlPattern("**/login"));
        mvc.perform(post(statusUrl).with(admin).with(csrf()).param("enabled","true")).andExpect(status().is3xxRedirection());
        mvc.perform(get("/account").with(reader)).andExpect(status().isOk());
    }

    @Test
    void graphDataIncludesEvidenceAndVisibleEndpoints() throws Exception {
        mvc.perform(get("/api/graph")).andExpect(status().isOk())
            .andExpect(jsonPath("$.nodes[0].slug").exists())
            .andExpect(jsonPath("$.edges[0].source_url").exists());
    }

    @Test
    void favoritesAreIdempotentAndPrivate() throws Exception {
        accounts.register("tester_save","Demo!Password123","试用收藏");
        var user=user("tester_save").roles("USER");
        String url="/api/me/favorites/founding";
        mvc.perform(post(url).with(user).param("selected","true")).andExpect(status().isForbidden());
        for(int i=0;i<2;i++) mvc.perform(post(url).with(user).with(csrf()).param("selected","true"))
            .andExpect(status().isOk()).andExpect(jsonPath("$.selected").value(true));
        assertEquals(1,db.queryForObject("SELECT COUNT(*) FROM favorite WHERE member_id=?",Integer.class,accounts.id("tester_save")));
        mvc.perform(get("/account").with(user)).andExpect(status().isOk())
            .andExpect(content().string(containsString("东北大学创建")));
        mvc.perform(post(url).with(user).with(csrf()).param("selected","false"))
            .andExpect(status().isOk()).andExpect(jsonPath("$.selected").value(false));
    }

    @Test
    void commentsRequireModerationAndOwnerDeletion() throws Exception {
        accounts.register("tester_note","Demo!Password123","档案读者");
        accounts.register("tester_other","Demo!Password123","另一读者");
        var reader=user("tester_note").roles("USER");
        var other=user("tester_other").roles("USER");
        var admin=user("admin_for_test").roles("ADMIN");
        mvc.perform(post("/api/me/comments/founding").with(reader).with(csrf()).param("body","我查看了北陵的建校档案。"))
            .andExpect(status().isCreated());
        long id=db.queryForObject("SELECT id FROM remark WHERE body=?",Long.class,"我查看了北陵的建校档案。");
        mvc.perform(get("/story/founding")).andExpect(content().string(org.hamcrest.Matchers.not(containsString("我查看了北陵的建校档案。"))));
        mvc.perform(post("/admin/comments/"+id+"/review").with(other).with(csrf()).param("action","APPROVED")).andExpect(status().isForbidden());
        mvc.perform(post("/admin/comments/"+id+"/review").with(admin).with(csrf()).param("action","APPROVED")).andExpect(status().is3xxRedirection());
        mvc.perform(get("/story/founding")).andExpect(content().string(containsString("我查看了北陵的建校档案。")));
        mvc.perform(post("/account/comments/"+id+"/delete").with(other).with(csrf())).andExpect(status().isNotFound());
        mvc.perform(post("/account/comments/"+id+"/delete").with(reader).with(csrf())).andExpect(status().is3xxRedirection());
    }

    @Test
    void administratorCanDraftPublishAndRemoveContent() throws Exception {
        var admin=user("admin_for_test").roles("ADMIN");
        for(String tab:new String[]{"content","sources","relations","media","comments","members"})
            mvc.perform(get("/admin").with(admin).param("tab",tab)).andExpect(status().isOk());
        accounts.register("visitor","Demo!Password123","普通读者");
        mvc.perform(get("/admin").with(user("visitor").roles("USER"))).andExpect(status().isForbidden());
        var request=post("/admin/content/save").with(admin).with(csrf()).param("slug","test-archival-record")
            .param("kind","event").param("title","测试档案").param("category","沿革").param("body","一条用于权限测试的记录。")
            .param("sort_year","1993").param("references","refname");
        mvc.perform(request).andExpect(status().is3xxRedirection());
        mvc.perform(get("/story/test-archival-record")).andExpect(status().isNotFound());
        mvc.perform(request.param("published","true")).andExpect(status().is3xxRedirection());
        mvc.perform(get("/story/test-archival-record")).andExpect(status().isOk());
        mvc.perform(post("/admin/content/test-archival-record/delete").with(admin).with(csrf())).andExpect(status().is3xxRedirection());
        mvc.perform(get("/story/test-archival-record")).andExpect(status().isOk());
        db.update("UPDATE content SET published=FALSE WHERE slug='test-archival-record'");
        mvc.perform(post("/admin/content/test-archival-record/delete").with(admin).with(csrf())).andExpect(status().is3xxRedirection());
        mvc.perform(get("/story/test-archival-record")).andExpect(status().isNotFound());
    }
}


