package edu.neu.chronicle;

import java.io.IOException;
import java.nio.file.Files;
import java.util.*;
import org.springframework.core.io.FileSystemResource;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.*;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
class AdminController {
    final AdminService service;
    final ArchiveRepository archive;
    AdminController(AdminService service,ArchiveRepository archive) { this.service=service; this.archive=archive; }

    @GetMapping("/admin")
    String admin(@RequestParam(defaultValue="content") String tab,@RequestParam(defaultValue="") String edit,
                 @RequestParam(defaultValue="") String kind,@RequestParam(defaultValue="") String q,Model model) {
        if(!List.of("content","sources","relations","media","comments","members").contains(tab)) tab="content";
        if(!ArchiveRepository.KINDS.containsKey(kind)) kind="";
        model.addAttribute("pageTitle","展馆管理");
        model.addAttribute("tab",tab);
        model.addAttribute("kind",kind);
        model.addAttribute("kinds",ArchiveRepository.KINDS);
        model.addAttribute("counts",archive.database().queryForMap("""
            SELECT (SELECT COUNT(*) FROM content WHERE published=TRUE) AS publication,
              (SELECT COUNT(*) FROM media) AS image_count,
              (SELECT COUNT(*) FROM remark WHERE moderation='PENDING') AS pending,
              (SELECT COUNT(*) FROM member) AS member_count
            """));
        var rows=switch(tab) {
            case "sources" -> archive.database().queryForList("SELECT * FROM historical_source ORDER BY id");
            case "relations" -> archive.database().queryForList("""
                SELECT r.*,a.slug AS from_slug,b.slug AS to_slug FROM relation r JOIN content a ON r.from_id=a.id
                JOIN content b ON r.to_id=b.id ORDER BY r.id DESC
                """);
            case "media" -> archive.database().queryForList("SELECT * FROM media ORDER BY id");
            case "comments" -> archive.database().queryForList("""
                SELECT r.id,r.body,r.moderation,c.title,m.username FROM remark r JOIN member m ON m.id=r.member_id
                JOIN content c ON c.id=r.content_id ORDER BY r.created_at DESC,r.id DESC
                """);
            case "members" -> archive.database().queryForList("SELECT id,username,nickname,role_name,enabled,created_at FROM member ORDER BY id");
            default -> kind.isEmpty()?archive.database().queryForList("SELECT * FROM content ORDER BY id DESC")
                                    :archive.database().queryForList("SELECT * FROM content WHERE kind=? ORDER BY id DESC",kind);
        };
        var clean=q.strip().toLowerCase(Locale.ROOT);
        model.addAttribute("q",q);
        model.addAttribute("rows",clean.isBlank()?rows:rows.stream().filter(row->
            java.util.stream.Stream.of("title","slug","nickname","username","from_slug","to_slug","id","body","label")
                .map(keyName->String.valueOf(row.getOrDefault(keyName,"")).toLowerCase(Locale.ROOT))
                .anyMatch(value->value.contains(clean))).toList());
        String key=tab.equals("content")?"slug":"id";
        Map<String,Object> form=new LinkedHashMap<>();
        if(!edit.isBlank()) rows.stream().filter(x->String.valueOf(x.get(key)).equals(edit)).findFirst().ifPresent(form::putAll);
        if(tab.equals("content")) {
            form.putIfAbsent("kind",kind.isBlank()?"event":kind);
            if(form.containsKey("id")) {
                form.put("references",String.join(", ",archive.database().queryForList("SELECT source_id FROM content_source WHERE content_id=?",String.class,form.get("id"))));
                form.put("chapters",String.join(", ",archive.database().queryForList("""
                    SELECT c.slug FROM hall_section h JOIN content c ON c.id=h.item_id WHERE h.hall_id=? ORDER BY ordinal_no
                    """,String.class,form.get("id"))));
            }
        }
        if(tab.equals("content") && form.containsKey("id"))
            model.addAttribute("sections",archive.sections(((Number)form.get("id")).longValue()));
        model.addAttribute("form",form);
        model.addAttribute("lookupSources",archive.database().queryForList("SELECT id,title FROM historical_source ORDER BY title"));
        model.addAttribute("lookupMedia",archive.database().queryForList("SELECT id,title FROM media ORDER BY title"));
        model.addAttribute("lookupContent",archive.database().queryForList("SELECT slug,title FROM content ORDER BY title"));
        return "admin";
    }

    @PostMapping("/admin/{tab}/save")
    String save(@PathVariable String tab,@RequestParam Map<String,String> values,
                @RequestParam(name="file",required=false) MultipartFile file,RedirectAttributes flash) {
        try {
            switch(tab) {
                case "content" -> service.content(values);
                case "sources" -> service.source(values);
                case "relations" -> service.relation(values);
                case "media" -> service.upload(values,file);
                default -> throw new IllegalArgumentException("未知管理模块。");
            }
            flash.addFlashAttribute("message","已保存。");
        } catch(IllegalArgumentException e) { flash.addFlashAttribute("error",e.getMessage()); }
        catch(DataIntegrityViolationException e) { flash.addFlashAttribute("error","请检查编号、出处、关系是否有效或重复。"); }
        catch(IOException e) { flash.addFlashAttribute("error","图片无法读取或保存。"); }
        flash.addAttribute("tab",tab);
        if (tab.equals("content") && values.containsKey("kind")) flash.addAttribute("kind",values.get("kind"));
        return "redirect:/admin";
    }

    @PostMapping("/admin/{tab}/{key}/delete")
    String delete(@PathVariable String tab,@PathVariable String key,RedirectAttributes flash) {
        try {
            int changed=switch(tab) {
                case "content" -> archive.database().update("DELETE FROM content WHERE slug=? AND published=FALSE",key);
                case "sources" -> archive.database().update("DELETE FROM historical_source WHERE id=?",key);
                case "relations" -> archive.database().update("DELETE FROM relation WHERE id=?",Long.parseLong(key));
                case "media" -> archive.database().update("DELETE FROM media WHERE id=?",key);
                default -> 0;
            };
            flash.addFlashAttribute(changed>0?"message":"error",changed>0?"已删除。":"请先将公开内容改为草稿，或检查记录是否还在。");
        } catch(DataIntegrityViolationException ex) {
            flash.addFlashAttribute("error","有其他数据引用此记录。请先调整引用，或将内容改为草稿。");
        }
        flash.addAttribute("tab",tab);
        return "redirect:/admin";
    }

    @PostMapping("/admin/comments/{id}/review")
    String review(@PathVariable long id,@RequestParam String action,RedirectAttributes flash) {
        if(Set.of("APPROVED","REJECTED","PENDING").contains(action)) {
            int changed=archive.database().update("UPDATE remark SET moderation=? WHERE id=?",action,id);
            flash.addFlashAttribute(changed==1?"message":"error",changed==1?"审核状态已更新。":"评论已不存在。");
        }
        return "redirect:/admin?tab=comments";
    }

    @PostMapping("/admin/members/{id}/status")
    String memberStatus(@PathVariable long id,@RequestParam boolean enabled,RedirectAttributes flash) {
        int changed=archive.database().update("UPDATE member SET enabled=? WHERE id=? AND role_name='USER'",enabled,id);
        flash.addFlashAttribute(changed==1?"message":"error",changed==1?"账号状态已更新。":"只能调整普通用户账号。");
        return "redirect:/admin?tab=members";
    }

    @PostMapping("/admin/sections/{slug}")
    String saveSection(@PathVariable String slug,@RequestParam int ordinal,@RequestParam String heading,
                       @RequestParam String body,@RequestParam String source,@RequestParam(defaultValue="") String media,
                       @RequestParam(defaultValue="false") boolean delete,RedirectAttributes flash) {
        try {
            service.section(slug,ordinal,heading,body,source,media,delete);
            flash.addFlashAttribute("message",delete?"已移除章节。":"章节已保存。");
        } catch(IllegalArgumentException | DataIntegrityViolationException ex) {
            flash.addFlashAttribute("error","请检查章节序号、标题、正文和出处。");
        }
        flash.addAttribute("edit",slug);
        return "redirect:/admin";
    }

    @GetMapping("/media/upload-{name}")
    ResponseEntity<FileSystemResource> uploaded(@PathVariable String name) {
        if(!name.matches("[a-f0-9-]{36}\\.(jpg|png)")) return ResponseEntity.notFound().build();
        var path=service.uploads.resolve(name);
        if(!Files.isRegularFile(path)) return ResponseEntity.notFound().build();
        var filename="upload-"+name;
        int published=archive.database().queryForObject("""
            SELECT COUNT(*) FROM media m JOIN content c ON m.id=c.media_id WHERE m.filename=? AND c.published=TRUE
            """,Integer.class,filename);
        if(published==0) return ResponseEntity.notFound().build();
        return ResponseEntity.ok().contentType(name.endsWith(".png")?MediaType.IMAGE_PNG:MediaType.IMAGE_JPEG)
            .body(new FileSystemResource(path));
    }
}

