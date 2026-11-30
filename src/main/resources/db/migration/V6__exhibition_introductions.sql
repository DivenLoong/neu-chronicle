-- Curatorial introductions attached to the six permanent exhibitions.
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT id,1,'从一枚校印到一座校园','创校档案的三个时间点各有意义：校印启用标记学校建立，开学典礼见证教学组织成形，北陵校舍则在教室开办之后逐步落成。请先看奠基影像，再沿着工厂、建筑系与校刊的线索，观察学校怎样积累起教学条件。','origin',NULL FROM content WHERE slug='first-light';
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT id,1,'在迁移的路线中寻找课堂','从北平借读到西安分校，再到开封的临时办事处与三台旧校舍，地图的每个节点都对应一种继续办学的办法。展厅把校园入口、学生和教职员的照片放在同一条线上，区分分地办学、集中办学与抗战胜利后的返沈。','move','kaifeng-office' FROM content WHERE slug='on-the-road';
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT id,1,'把名字放回工作现场','测绘照片、运动员留影、教师正在授课的画面，保留了人们在做什么。参观可从照片入手，逐步连到梁思成与林徽因的课程，或刘长春的参赛经历。请留意单人肖像、工作影像与馆藏物件的区别。','architect',NULL FROM content WHERE slug='people-stories';
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT id,1,'工科如何走出学馆','以院系设置表辨认专业布局，再看南湖建设影像与高炉课堂。学馆、试验设备、厂矿与生产实习一起构成当时的培养环境。靳树梁的教学经历有助于连接这些场所。','educator-jin','jin-exam' FROM content WHERE slug='industry-stories';
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT id,1,'一份成果怎样走向现场','观察科研影像时，可以从一块钢板、一次控制试验或一份批复出发。轧制与冷却研究把材料性能落实到能够执行的工艺，连续生产的自动控制又要求测量和调节共同工作。最后一章把视线引向面向工业智能的跨学科培养。','roll','steel-sample' FROM content WHERE slug='research-stories';
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT id,1,'在不同年代的校园里找同一条路','南湖校门、学馆和宿舍留有工科校园形成之初的空间线索。浑南校区的建设照片记录了另一次主动规划校园的过程。复名文件与百年大会则留下制度沿革和校友记忆，可沿着展厅最后的校园光影入口观察南湖校门的变化。','hunnan',NULL FROM content WHERE slug='campus-stories';
INSERT INTO hall_section(hall_id,ordinal_no,item_id) SELECT a.id,9,b.id FROM content a CROSS JOIN content b WHERE a.slug='research-stories' AND b.slug='wang-guodong';
INSERT INTO hall_section(hall_id,ordinal_no,item_id) SELECT a.id,7,b.id FROM content a CROSS JOIN content b WHERE a.slug='industry-stories' AND b.slug='jin-shuliang';
-- Campus evidence: location and season.
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES('campus-blossoms','接下来的东北大学，是这样的','东北大学校园号／中国大学生在线','https://xyh.univs.cn/a/xyh_xyh_dbdx/260427/2039536.shtml','2026-04-27','2026-11-17','东北大学校园号的春季摄影与植物、地点说明。');
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES('campus-ginkgo','东北大学校园秋日打卡点','东北大学校园号／中国大学生在线','https://xyh.univs.cn/a/xyh_xyh_dbdx/260506/2040094.shtml','2026-05-06','2026-11-17','原文在浑南校区小节标注秋日取景点；网页刊发日期不是拍摄日期。');
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES('heshi-campus','何世礼教学馆整体改造工程','东北大学','https://jjch.neu.edu.cn/2020/1105/c7702a182289/pagem.htm','2020-11-05','2026-11-17','核对何世礼教学馆位于南湖校区。');
INSERT INTO media(id,title,category,filename,thumbnail,display_year,credit,license_label,width_px,height_px,source_id) VALUES('nanhu-cornel','何世礼教学馆前的山茱萸','春日校园','nanhu-cornel.webp','nanhu-cornel-thumb.webp',NULL,'东北大学校园号／中国大学生在线','原页未标注开放许可 · 本地展陈',1080,781,'campus-blossoms');
INSERT INTO content(slug,kind,title,category,sort_year,date_label,body,media_id,published) VALUES('image-nanhu-cornel','image','何世礼教学馆前的山茱萸','春日校园',NULL,'','东大校园号的春季摄影将这处山茱萸标注在何世礼教学馆前。校方工程档案确认该教学馆在南湖校区。','nanhu-cornel',1);
INSERT INTO content_source(content_id,source_id) SELECT id,'campus-blossoms' FROM content WHERE slug='image-nanhu-cornel';
INSERT INTO content_source(content_id,source_id) SELECT id,'heshi-campus' FROM content WHERE slug='image-nanhu-cornel';
INSERT INTO campus_photo(content_id,campus,season) SELECT id,'nanhu','spring' FROM content WHERE slug='image-nanhu-cornel';
INSERT INTO relation(from_id,to_id,label,source_id) SELECT a.id,b.id,'取景校区','campus-blossoms' FROM content a CROSS JOIN content b WHERE a.slug='image-nanhu-cornel' AND b.slug='nanhu';
INSERT INTO media(id,title,category,filename,thumbnail,display_year,credit,license_label,width_px,height_px,source_id) VALUES('hunnan-library-west','浑南图书馆西侧的秋日树影','秋日校园','hunnan-library-west.webp','hunnan-library-west-thumb.webp',NULL,'东北大学校园号／中国大学生在线','原页未标注开放许可 · 本地展陈',1014,1350,'campus-ginkgo');
INSERT INTO content(slug,kind,title,category,sort_year,date_label,body,media_id,published) VALUES('image-hunnan-library-west','image','浑南图书馆西侧的秋日树影','秋日校园',NULL,'','秋季摄影专题标注了图书馆西侧取景点。图书馆外的绿地与树冠呈现秋季的色彩变化。','hunnan-library-west',1);
INSERT INTO content_source(content_id,source_id) SELECT id,'campus-ginkgo' FROM content WHERE slug='image-hunnan-library-west';
INSERT INTO campus_photo(content_id,campus,season) SELECT id,'hunnan','autumn' FROM content WHERE slug='image-hunnan-library-west';
INSERT INTO relation(from_id,to_id,label,source_id) SELECT a.id,b.id,'取景校区','campus-ginkgo' FROM content a CROSS JOIN content b WHERE a.slug='image-hunnan-library-west' AND b.slug='hunnan';
INSERT INTO media(id,title,category,filename,thumbnail,display_year,credit,license_label,width_px,height_px,source_id) VALUES('hunnan-library-south','浑南图书馆南侧的秋日夕照','秋日校园','hunnan-library-south.webp','hunnan-library-south-thumb.webp',NULL,'东北大学校园号／中国大学生在线','原页未标注开放许可 · 本地展陈',1080,1440,'campus-ginkgo');
INSERT INTO content(slug,kind,title,category,sort_year,date_label,body,media_id,published) VALUES('image-hunnan-library-south','image','浑南图书馆南侧的秋日夕照','秋日校园',NULL,'','从图书馆南侧望向傍晚的树影。按原页标注的校区、方位和季节归档。','hunnan-library-south',1);
INSERT INTO content_source(content_id,source_id) SELECT id,'campus-ginkgo' FROM content WHERE slug='image-hunnan-library-south';
INSERT INTO campus_photo(content_id,campus,season) SELECT id,'hunnan','autumn' FROM content WHERE slug='image-hunnan-library-south';
INSERT INTO relation(from_id,to_id,label,source_id) SELECT a.id,b.id,'取景校区','campus-ginkgo' FROM content a CROSS JOIN content b WHERE a.slug='image-hunnan-library-south' AND b.slug='hunnan';
