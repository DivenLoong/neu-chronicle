package edu.neu.chronicle;

import java.io.IOException;
import java.net.URI;
import java.nio.file.*;
import java.util.*;
import javax.imageio.ImageIO;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

@Service
class AdminService {
    final JdbcTemplate db;
    final Path uploads;
    AdminService(JdbcTemplate db,@Value("${chronicle.upload-dir}") String storage) {
        this.db=db;
        this.uploads=Path.of(storage).toAbsolutePath().normalize();
    }

    static String field(Map<String,String> values,String key,int max) {
        return AccountService.bounded(values.get(key),1,max,"请填写「"+key+"」，长度不能超过 "+max+"。");
    }

    static String optional(Map<String,String> values,String key,int max) {
        return AccountService.bounded(values.getOrDefault(key,""),0,max,"「"+key+"」长度不能超过 "+max+"。");
    }

    static String key(Map<String,String> v,String name,int max) {
        String value=field(v,name,max);
        if (!value.matches("[a-z0-9][a-z0-9-]*")) throw new IllegalArgumentException("编号只能包含小写字母、数字和短横线。");
        return value;
    }

    static Integer year(Map<String,String> v,String name) {
        String value=optional(v,name,4);
        if(value.isBlank()) return null;
        int year=Integer.parseInt(value);
        if(year<1800 || year>2200) throw new IllegalArgumentException("年份需在 1800–2200 之间。");
        return year;
    }

    long id(String slug) {
        var results=db.queryForList("SELECT id FROM content WHERE slug=?",Long.class,slug);
        if(results.isEmpty()) throw new IllegalArgumentException("内容不存在："+slug);
        return results.get(0);
    }

    @Transactional
    public void section(String slug,int ordinal,String heading,String body,String source,String media,boolean delete) {
        if(ordinal<1||ordinal>99) throw new IllegalArgumentException("章节序号应在 1–99。");
        var ids=db.queryForList("SELECT id FROM content WHERE slug=? FOR UPDATE",Long.class,slug);
        if(ids.isEmpty()) throw new IllegalArgumentException("内容不存在。");
        long id=ids.get(0);
        if(delete) { db.update("DELETE FROM story_section WHERE content_id=? AND ordinal_no=?",id,ordinal); return; }
        String title=AccountService.bounded(heading,1,150,"标题不合法。");
        String text=AccountService.bounded(body,1,20000,"正文不合法。");
        String photo=media.isBlank()?null:media;
        if(db.update("UPDATE story_section SET heading=?,body=?,source_id=?,media_id=? WHERE content_id=? AND ordinal_no=?",
                     title,text,source,photo,id,ordinal)==0)
            db.update("INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) VALUES(?,?,?,?,?,?)",
                      id,ordinal,title,text,source,photo);
    }

    @Transactional
    void content(Map<String,String> v) {
        String slug=key(v,"slug",110);
        String type=field(v,"kind",20);
        if(!ArchiveRepository.KINDS.containsKey(type)) throw new IllegalArgumentException("未知内容类别。");
        String title=field(v,"title",220), category=field(v,"category",80), body=field(v,"body",20000);
        String date=optional(v,"date_label",80), media=optional(v,"media_id",100);
        Integer year=year(v,"sort_year");
        boolean publish="true".equals(v.get("published"));
        var refs=split(v.get("references"));
        var chapters=split(v.get("chapters"));
        if(publish && refs.isEmpty()) throw new IllegalArgumentException("发布内容前请关联资料来源。");
        if(!"hall".equals(type) && !chapters.isEmpty()) throw new IllegalArgumentException("只有展厅可以设置章节。");
        if(chapters.contains(slug)) throw new IllegalArgumentException("展厅不能把自己列为章节。");
        if(publish && "image".equals(type) && media.isBlank()) throw new IllegalArgumentException("发布影像前请选择图片。");
        Object mediaId=media.isBlank()?null:media;
        if (db.update("""
            UPDATE content SET kind=?,title=?,category=?,sort_year=?,date_label=?,body=?,media_id=?,published=? WHERE slug=?
            """,type,title,category,year,date,body,mediaId,publish,slug)==0) {
            db.update("""
                INSERT INTO content(slug,kind,title,category,sort_year,date_label,body,media_id,published)
                VALUES(?,?,?,?,?,?,?,?,?)
                """,slug,type,title,category,year,date,body,mediaId,publish);
        }
        long id=id(slug);
        db.update("DELETE FROM content_source WHERE content_id=?",id);
        for(String ref:refs) db.update("INSERT INTO content_source(content_id,source_id) VALUES(?,?)",id,ref);
        db.update("DELETE FROM hall_section WHERE hall_id=?",id);
        int ordinal=1;
        for(String chapter:chapters) db.update("INSERT INTO hall_section(hall_id,ordinal_no,item_id) VALUES(?,?,?)",id,ordinal++,id(chapter));
    }

    private static List<String> split(String raw) {
        if(raw==null || raw.isBlank()) return List.of();
        if(raw.length()>8000) throw new IllegalArgumentException("关联列表过长。");
        return Arrays.stream(raw.strip().split("[,，\\s]+")).filter(s->!s.isBlank()).distinct().toList();
    }

    @Transactional
    void source(Map<String,String> v) {
        String id=key(v,"id",140), title=field(v,"title",240), org=field(v,"organization",180);
        String url=field(v,"url",800), date=optional(v,"publication_date",24), accessed=optional(v,"accessed_on",24), note=optional(v,"note",900);
        URI uri=URI.create(url);
        if(uri.getHost()==null || !List.of("https","http").contains(uri.getScheme())) throw new IllegalArgumentException("来源网址需为 http 或 https。");
        if(db.update("UPDATE historical_source SET title=?,organization=?,url=?,publication_date=?,accessed_on=?,note=? WHERE id=?",
                title,org,url,date,accessed,note,id)==0)
            db.update("INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES(?,?,?,?,?,?,?)",
                id,title,org,url,date,accessed,note);
    }

    @Transactional
    void relation(Map<String,String> v) {
        long from=id(field(v,"from_slug",110)), to=id(field(v,"to_slug",110));
        if(from==to) throw new IllegalArgumentException("请为关系选择两个不同的节点。");
        String label=field(v,"label",120), source=field(v,"source_id",140), edit=optional(v,"id",20);
        if(edit.isBlank()) db.update("INSERT INTO relation(from_id,to_id,label,source_id) VALUES(?,?,?,?)",from,to,label,source);
        else if(db.update("UPDATE relation SET from_id=?,to_id=?,label=?,source_id=? WHERE id=?",from,to,label,source,Long.parseLong(edit))!=1)
            throw new IllegalArgumentException("关系不存在。");
    }

    @Transactional
    void upload(Map<String,String> v,MultipartFile file) throws IOException {
        String id=key(v,"id",100), title=field(v,"title",220), category=field(v,"category",40);
        String credit=field(v,"credit",240), license=field(v,"license_label",180), source=field(v,"source_id",140);
        Integer year=year(v,"display_year");
        if(db.queryForObject("SELECT COUNT(*) FROM historical_source WHERE id=?",Integer.class,source)==0)
            throw new IllegalArgumentException("请选择已有资料来源。");
        if(file==null || file.isEmpty()) {
            if(db.update("UPDATE media SET title=?,category=?,display_year=?,credit=?,license_label=?,source_id=? WHERE id=?",
                title,category,year,credit,license,source,id)==0) throw new IllegalArgumentException("新增影像需要上传 JPEG 或 PNG 文件。");
            return;
        }
        try(var input=ImageIO.createImageInputStream(file.getInputStream())) {
            var readers=ImageIO.getImageReaders(input);
            if(!readers.hasNext()) throw new IllegalArgumentException("只接受 JPEG 或 PNG。");
            var reader=readers.next();
            try {
                String format=reader.getFormatName().toLowerCase(Locale.ROOT);
                if(!List.of("jpeg","png").contains(format)) throw new IllegalArgumentException("只接受 JPEG 或 PNG。");
                reader.setInput(input,true,true);
                int width=reader.getWidth(0), height=reader.getHeight(0);
                if(width<1 || height<1 || width>4096 || height>4096) throw new IllegalArgumentException("图片边长不得超过 4096 像素。");
                var decoded=reader.read(0);
                Files.createDirectories(uploads);
                String diskName=UUID.randomUUID()+"."+(format.equals("jpeg")?"jpg":"png");
                Path output=uploads.resolve(diskName);
                if(!ImageIO.write(decoded,format,output.toFile())) throw new IOException("影像写入失败");
                String path="upload-"+diskName;
                try {
                    if(db.update("""
                        UPDATE media SET title=?,category=?,filename=?,thumbnail=?,display_year=?,credit=?,license_label=?,width_px=?,height_px=?,source_id=? WHERE id=?
                        """,title,category,path,path,year,credit,license,width,height,source,id)==0)
                        db.update("""
                            INSERT INTO media(id,title,category,filename,thumbnail,display_year,credit,license_label,width_px,height_px,source_id)
                            VALUES(?,?,?,?,?,?,?,?,?,?,?)
                            """,id,title,category,path,path,year,credit,license,width,height,source);
                } catch(RuntimeException ex) { Files.deleteIfExists(output); throw ex; }
            } finally { reader.dispose(); }
        }
    }
}

