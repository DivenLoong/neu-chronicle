package edu.neu.chronicle;

import java.security.Principal;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
class MemberController {
    final ArchiveRepository archive;
    final AccountService accounts;

    final VisitorService visitors;

    MemberController(ArchiveRepository archive, AccountService accounts, VisitorService visitors) {
        this.archive=archive;
        this.accounts=accounts;
        this.visitors=visitors;
    }

    @GetMapping({"/login","/register"})
    String entry(jakarta.servlet.http.HttpServletRequest request,Model model) {
        boolean signup=request.getRequestURI().substring(request.getContextPath().length()).equals("/register");
        model.addAttribute("pageTitle",signup?"创建账户":"登录展馆");
        model.addAttribute("signup",signup);
        return "entry";
    }

    @PostMapping("/register")
    String register(@RequestParam String username,@RequestParam String password,@RequestParam String nickname,RedirectAttributes flash) {
        try {
            if (accounts.register(username,password,nickname)) return "redirect:/login?registered";
            flash.addFlashAttribute("error","用户名已存在，请选择另一个。");
        } catch (IllegalArgumentException ex) {
            flash.addFlashAttribute("error",ex.getMessage());
        }
        return "redirect:/register";
    }

    @GetMapping("/account")
    String account(Principal user,@RequestParam(defaultValue="") String kind,
                   @RequestParam(required=false) Long album,Model model) {
        var member=accounts.member(user.getName());
        model.addAttribute("pageTitle","我的展馆");
        model.addAttribute("member",member);
        long id=((Number)member.get("id")).longValue();
        var albums=visitors.albums(id);
        if(album!=null && albums.stream().noneMatch(a->((Number)a.get("id")).longValue()==album))
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        model.addAttribute("albums",albums);
        model.addAttribute("selectedAlbum",album);
        model.addAttribute("kinds",ArchiveRepository.KINDS);
        model.addAttribute("kind",kind);
        model.addAttribute("favorites",visitors.favorites(id,kind,album));
        model.addAttribute("favoriteTotal",visitors.favoriteCount(id));
        model.addAttribute("recent",visitors.recent(id));
        model.addAttribute("comments",archive.database().queryForList("""
            SELECT r.id,r.body,r.moderation,r.created_at,c.slug,c.title,c.published
            FROM remark r JOIN content c ON c.id=r.content_id WHERE r.member_id=?
            ORDER BY r.created_at DESC,r.id DESC
            """,id));
        return "account";
    }

    @PostMapping("/account/albums")
    String createAlbum(Principal user,@RequestParam String title,RedirectAttributes flash) {
        try { visitors.createAlbum(accounts.id(user.getName()),title); }
        catch(IllegalArgumentException ex) { flash.addFlashAttribute("error",ex.getMessage()); }
        return "redirect:/account#albums";
    }

    @PostMapping("/account/albums/{id}/rename")
    String renameAlbum(Principal user,@PathVariable long id,@RequestParam String title,RedirectAttributes flash) {
        try { visitors.renameAlbum(accounts.id(user.getName()),id,title); }
        catch(IllegalArgumentException ex) { flash.addFlashAttribute("error",ex.getMessage()); }
        return "redirect:/account?album="+id+"#albums";
    }

    @PostMapping("/account/albums/{id}/delete")
    String deleteAlbum(Principal user,@PathVariable long id) {
        visitors.removeAlbum(accounts.id(user.getName()),id);
        return "redirect:/account#albums";
    }

    @PostMapping("/account/album-items/{slug}")
    String assign(Principal user,@RequestParam long album,@PathVariable String slug,@RequestParam boolean selected) {
        visitors.assign(accounts.id(user.getName()),album,contentId(slug),selected);
        return selected ? "redirect:/account#saved" : "redirect:/account?album="+album+"#saved";
    }

    @PostMapping("/account/history/clear")
    String clearHistory(Principal user) {
        visitors.clearHistory(accounts.id(user.getName()));
        return "redirect:/account#recent";
    }

    @PostMapping("/account/profile")
    String profile(Principal user,@RequestParam String nickname,RedirectAttributes flash) {
        try {
            String clean=AccountService.bounded(nickname,2,50,"昵称需为 2–50 个字。");
            archive.database().update("UPDATE member SET nickname=? WHERE id=?",clean,accounts.id(user.getName()));
            flash.addFlashAttribute("message","昵称已更新。");
        } catch (IllegalArgumentException ex) { flash.addFlashAttribute("error",ex.getMessage()); }
        return "redirect:/account";
    }

    @PostMapping("/account/comments/{id}/delete")
    String delete(@PathVariable long id,Principal user) {
        if (archive.database().update("DELETE FROM remark WHERE id=? AND member_id=?",id,accounts.id(user.getName()))==0)
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        return "redirect:/account";
    }

    @PostMapping("/account/favorites/{slug}/delete")
    String unfavorite(@PathVariable String slug,Principal user) {
        archive.database().update("""
            DELETE FROM favorite WHERE member_id=? AND content_id IN (SELECT id FROM content WHERE slug=?)
            """,accounts.id(user.getName()),slug);
        return "redirect:/account";
    }

    @GetMapping("/api/me/favorites/{slug}")
    @ResponseBody
    Map<String,Object> favoriteStatus(@PathVariable String slug,Principal user) {
        return Map.of("selected",accounts.favorite(accounts.id(user.getName()),contentId(slug)));
    }

    @PostMapping("/api/me/favorites/{slug}")
    @ResponseBody
    Map<String,Object> favorite(@PathVariable String slug,@RequestParam boolean selected,Principal user) {
        long id=contentId(slug);
        accounts.favorite(accounts.id(user.getName()),id,selected);
        return Map.of("selected",selected);
    }

    @PostMapping("/api/me/comments/{slug}")
    @ResponseBody
    ResponseEntity<Map<String,String>> comment(@PathVariable String slug,@RequestParam String body,Principal user) {
        try {
            accounts.comment(accounts.id(user.getName()),contentId(slug),body);
            return ResponseEntity.status(201).body(Map.of("message","评论已提交，审核通过后会显示在展品页。"));
        } catch(IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("message",ex.getMessage()));
        }
    }

    long contentId(String slug) {
        return ((Number)archive.find(slug).orElseThrow(()->new ResponseStatusException(HttpStatus.NOT_FOUND)).get("id")).longValue();
    }
}



