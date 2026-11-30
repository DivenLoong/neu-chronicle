package edu.neu.chronicle;

import java.security.Principal;
import java.util.*;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@Controller
class PublicController {
    final ArchiveRepository archive;
    final AccountService accounts;

    final VisitorService visitors;

    PublicController(ArchiveRepository archive,AccountService accounts,VisitorService visitors) {
        this.archive=archive;
        this.accounts=accounts;
        this.visitors=visitors;
    }

    @GetMapping("/")
    String home(Model model) {
        model.addAttribute("pageTitle","时光东大");
        model.addAttribute("phases",archive.list("phase"));
        model.addAttribute("halls",archive.list("hall"));
        model.addAttribute("people",List.of("wang-yongjiang","liang","liu-changchun").stream().map(archive::find).flatMap(Optional::stream).toList());
        model.addAttribute("frames",pick("image-santai-gate","image-nanhu-build","image-nanhu-facade"));
        model.addAttribute("milestones",pick("founding","santai-move","nanhu-start","rename"));
        model.addAttribute("recentRemarks",archive.recentPublicRemarks());
        return "home";
    }

    @GetMapping("/timeline")
    String timeline(@RequestParam(defaultValue="") String q,@RequestParam(defaultValue="") String category,
                    @RequestParam(defaultValue="") String phase,@RequestParam(required=false) Integer year,Model model) {
        model.addAttribute("pageTitle","历史长河");
        model.addAttribute("items",archive.list("event",q,category,year,phase));
        model.addAttribute("categories",archive.categories("event"));
        model.addAttribute("participants",archive.eventPeople().stream().collect(java.util.stream.Collectors.groupingBy(p->p.get("event_slug"))));
        model.addAttribute("phases",archive.list("phase"));
        var currentPhase=phase.isBlank()?Optional.<Map<String,Object>>empty():archive.find(phase).filter(x->"phase".equals(x.get("kind")));
        model.addAttribute("activePhase",currentPhase.orElse(null));
        model.addAttribute("eraPhoto",currentPhase.orElseGet(()->archive.find("image-nanhu-build").orElse(null)));
        model.addAttribute("selectedPhase",phase);
        model.addAttribute("selectedYear",year);
        model.addAttribute("selectedCategory",category);
        model.addAttribute("q",q);
        return "timeline";
    }

    @GetMapping({"/people","/events","/places","/archive","/halls"})
    String collection(jakarta.servlet.http.HttpServletRequest req,@RequestParam(defaultValue="") String q,
                      @RequestParam(defaultValue="") String category,@RequestParam(required=false) Integer year,Model model) {
        String route=req.getRequestURI().substring(req.getContextPath().length());
        String kind=switch(route) {
            case "/people" -> "person"; case "/events" -> "event"; case "/places" -> "place";
            case "/archive" -> "image"; default -> "hall";
        };
        String title=switch(kind) {
            case "person" -> "人物档案"; case "event" -> "事件档案"; case "place" -> "历史空间";
            case "image" -> "影像档案"; default -> "数字展厅";
        };
        model.addAttribute("pageTitle",title);
        model.addAttribute("kind",kind);
        model.addAttribute("route",route);
        model.addAttribute("items",archive.list(kind,q,category,year,null));
        model.addAttribute("categories",archive.categories(kind));
        model.addAttribute("selectedCategory",category);
        model.addAttribute("selectedYear",year);
        model.addAttribute("q",q);
        return kind.equals("hall") ? "exhibitions" : "collection";
    }

    @GetMapping("/story/{slug}")
    String detail(@PathVariable String slug,Model model,Principal principal) {
        var item=archive.find(slug).orElseThrow(()->new ResponseStatusException(HttpStatus.NOT_FOUND));
        long id=((Number)item.get("id")).longValue();
        boolean hall="hall".equals(item.get("kind"));
        model.addAttribute("pageTitle",item.get("title"));
        model.addAttribute("item",item);
        model.addAttribute("kindLabel",ArchiveRepository.KINDS.get(item.get("kind")));
        model.addAttribute("sources",archive.sources(id));
        var sections=archive.sections(id);
        model.addAttribute("sections",sections);
        model.addAttribute("nextHall",hall ? nextHall(slug) : null);
        if(principal!=null) visitors.viewed(accounts.id(principal.getName()),id);
        var related=archive.related(id);
        model.addAttribute("related",related);
        var connectedEvents=related.stream().filter(x->x.get("kind").equals("event")).collect(
            java.util.stream.Collectors.toMap(x->x.get("slug"),x->x,(a,b)->a,LinkedHashMap::new));
        model.addAttribute("lifeEvents",item.get("kind").equals("person")?connectedEvents.values():List.of());
        model.addAttribute("remarks",archive.publicRemarks(id));
        model.addAttribute("saved",principal!=null && accounts.favorite(accounts.id(principal.getName()),id));
        model.addAttribute("chapters",hall?archive.chapters(id):List.of());
        return hall?"hall":"story";
    }

    private List<Map<String,Object>> pick(String... slugs) {
        return Arrays.stream(slugs).map(archive::find).flatMap(Optional::stream).toList();
    }

    private Map<String,Object> nextHall(String slug) {
        var halls=archive.list("hall");
        for(int i=0;i<halls.size();i++) {
            if(halls.get(i).get("slug").equals(slug)) return halls.get((i+1)%halls.size());
        }
        return null;
    }

    @GetMapping("/campus")
    String campus(@RequestParam(defaultValue="") String site,@RequestParam(defaultValue="") String season,Model model) {
        model.addAttribute("pageTitle","四季东大");
        model.addAttribute("items",archive.campus(site,season));
        model.addAttribute("site",site);
        model.addAttribute("season",season);
        model.addAttribute("sites",List.of(Map.of("id","nanhu","label","南湖校区"),Map.of("id","hunnan","label","浑南校区")));
        model.addAttribute("seasons",List.of(Map.of("id","spring","label","春"),Map.of("id","summer","label","夏"),Map.of("id","autumn","label","秋"),Map.of("id","winter","label","冬")));
        return "campus";
    }

    @GetMapping("/search")
    String search(@RequestParam(defaultValue="") String q,@RequestParam(defaultValue="") String kind,Model model) {
        var clean=q.strip();
        clean=clean.substring(0,Math.min(clean.length(),80));
        model.addAttribute("pageTitle","检索展馆");
        model.addAttribute("q",clean);
        model.addAttribute("kind",kind);
        model.addAttribute("kinds",ArchiveRepository.KINDS);
        model.addAttribute("items",clean.isBlank()?List.of():archive.list(ArchiveRepository.KINDS.containsKey(kind)?kind:null,clean,null,null,null));
        return "search";
    }

    @GetMapping("/graph")
    String graph(Model model) { model.addAttribute("pageTitle","校史关系图谱"); return "graph"; }

    @GetMapping("/api/graph")
    @ResponseBody
    Map<String,Object> graphData() { return archive.graph(); }

    @GetMapping("/sources")
    String sources(Model model) {
        model.addAttribute("pageTitle","展陈出处");
        model.addAttribute("sources",archive.database().queryForList("SELECT * FROM historical_source ORDER BY id"));
        return "sources";
    }
}




