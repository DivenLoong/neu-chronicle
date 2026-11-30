package edu.neu.chronicle;

import java.util.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.userdetails.*;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
class AccountService implements UserDetailsService {
    final JdbcTemplate db;
    final PasswordEncoder encoder;

    AccountService(JdbcTemplate db, PasswordEncoder encoder) {
        this.db=db;
        this.encoder=encoder;
    }

    static String username(String value) { return value == null ? "" : value.strip().toLowerCase(Locale.ROOT); }

    boolean register(String name, String password, String nickname) {
        String clean = username(name);
        if (!clean.matches("[a-z0-9_-]{4,32}")) throw new IllegalArgumentException("用户名需为 4–32 位字母、数字、下划线或短横线。");
        var label=bounded(nickname,2,50,"昵称需为 2–50 个字。");
        try {
            db.update("INSERT INTO member(username,password_hash,nickname,role_name) VALUES(?,?,?,'USER')",
                clean,encode(password),label);
            return true;
        } catch (DuplicateKeyException ex) { return false; }
    }

    String encode(String password) {
        if (password == null || password.length() < 8 || password.getBytes(java.nio.charset.StandardCharsets.UTF_8).length>72)
            throw new IllegalArgumentException("密码至少 8 个字符，UTF-8 编码不超过 72 字节。");
        return encoder.encode(password);
    }

    @Override
    public UserDetails loadUserByUsername(String name) {
        return db.queryForList("SELECT username,password_hash,role_name,enabled FROM member WHERE username=?",username(name))
            .stream().findFirst().map(r->User.withUsername(r.get("username").toString())
                .password(r.get("password_hash").toString()).roles(r.get("role_name").toString()).disabled(!Boolean.TRUE.equals(r.get("enabled"))).build())
            .orElseThrow(()->new UsernameNotFoundException("用户不存在"));
    }

    Map<String,Object> member(String name) {
        return db.queryForMap("SELECT id,username,nickname,role_name,created_at,demo_account FROM member WHERE username=?",name);
    }

    boolean enabled(String name) {
        return Boolean.TRUE.equals(db.queryForObject("SELECT COUNT(*)>0 FROM member WHERE username=? AND enabled=TRUE",Boolean.class,name));
    }

    long id(String name) { return ((Number) member(name).get("id")).longValue(); }

    boolean favorite(long member,long content) {
        return Boolean.TRUE.equals(db.queryForObject("SELECT COUNT(*)>0 FROM favorite WHERE member_id=? AND content_id=?",
            Boolean.class,member,content));
    }

    void favorite(long member,long content,boolean selected) {
        if (selected) {
            try { db.update("INSERT INTO favorite(member_id,content_id) VALUES(?,?)",member,content); }
            catch (DuplicateKeyException alreadySaved) { /* Idempotent. */ }
        } else db.update("DELETE FROM favorite WHERE member_id=? AND content_id=?",member,content);
    }

    void comment(long member,long content,String body) {
        db.update("INSERT INTO remark(member_id,content_id,body) VALUES(?,?,?)",
            member,content,bounded(body,1,600,"评论需要 1–600 个字符。"));
    }

    static String bounded(String text,int min,int max,String message) {
        var clean=text==null?"":text.strip();
        if(clean.length()<min || clean.length()>max) throw new IllegalArgumentException(message);
        return clean;
    }

    @Bean
    ApplicationRunner initializeAdmin(@Value("${chronicle.admin.username}") String name,
                                      @Value("${chronicle.admin.password}") String password) {
        return args -> {
            if (name.isBlank() && password.isBlank()) return;
            String clean=username(name);
            if (!clean.matches("[a-z0-9_-]{4,32}")) throw new IllegalArgumentException("演示管理员用户名不合法");
            var existing=db.queryForList("SELECT role_name FROM member WHERE username=?",String.class,clean);
            if (existing.isEmpty())
                db.update("INSERT INTO member(username,password_hash,nickname,role_name) VALUES(?,?,?,'ADMIN')",clean,encode(password),"展馆管理员");
            else if (!existing.get(0).equals("ADMIN"))
                throw new IllegalStateException("配置的管理员用户名已被普通用户占用");
        };
    }
}


