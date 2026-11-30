package edu.neu.chronicle;

import java.security.Principal;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

@ControllerAdvice
class PageContext {
    @ModelAttribute("currentUser")
    String currentUser(Principal user) { return user==null?null:user.getName(); }

    @ModelAttribute("administrator")
    boolean administrator() {
        var auth=SecurityContextHolder.getContext().getAuthentication();
        return auth!=null && auth.getAuthorities().stream().anyMatch(a->"ROLE_ADMIN".equals(a.getAuthority()));
    }
}
