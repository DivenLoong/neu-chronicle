-- Expanded encyclopedia entries and corrections from a page-by-page image audit.
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES ('centennial8','庆祝东北大学建校 100 周年大会隆重举行','东北大学新闻网','https://neunews.neu.edu.cn/sshx/info/1015/1430.htm','2023-09-16','2026-11-17','大会日期、地点、现场影像和与会代表。');
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES ('moe-list8','关于公布世界一流大学和一流学科建设高校及建设学科名单的通知','教育部／财政部／国家发展改革委','https://www.moe.gov.cn/srcsite/A22/moe_843/201709/t20170921_314942.html','2017-09','2026-11-17','首轮名单公布通知及附件。');
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES ('gold-record8','1990 年以来高校合并情况（截至 2006 年 5 月 15 日）','教育部','https://www.moe.gov.cn/srcsite/A03/moe_634/200605/t20060515_88440.html','2006-05-15','2026-11-17','院校合并历史汇总。');
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES ('moe-direct8','教育部关于东北大学等 10 所学校的管理实施意见','教育部／中国教育和科研计算机网','https://www.edu.cn/zong_he_806/20060323/t20060323_110444.shtml','','2026-11-17','划转后直属和省部共建共管的制度安排。');
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES ('moe-future8','教育部办公厅关于公布首批未来技术学院名单的通知','教育部','https://www.moe.gov.cn/srcsite/A08/moe_742/s3860/202105/t20210526_533701.html','2021-05','2026-11-17','首批名单、交叉培养与建设要求。');
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES ('software8','东软集团创造东北大学多个全国第一','东北大学新闻网／人民网','https://neunews.neu.edu.cn/info/1003/432581.htm','2023-09','2026-11-17','研究室、早期软件应用、大学科学园与后续产业发展。');
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES ('neuq-intro8','东北大学秦皇岛分校简介','东北大学秦皇岛分校本科招生网','https://zs.neuq.edu.cn/info/1016/1184.htm','','2026-11-17','1987 年分院设立、1993 年更名及 1998 年调整。');
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES ('zang-author8','先父臧启芳','臧英年／中国作家网','https://www.chinawriter.com.cn/n1/2018/0522/c404064-30006388.html','2018-05-22','2026-11-17','早年求学、著译及家属对战后生活的记录。');
INSERT INTO historical_source(id,title,organization,url,publication_date,accessed_on,note) VALUES ('lin-program8','“以林徽因作为连接点，促进美中文化交流”','清华大学／新华每日电讯','https://www.tsinghua.edu.cn/info/1182/111901.htm','2024-05','2026-11-17','宾大求学记录、建筑教育经历及追授学位。');
INSERT INTO media(id,title,category,filename,thumbnail,display_year,credit,license_label,width_px,height_px,source_id) VALUES ('centennial-hall8','2023 年东北大学建校百年庆祝大会会场','历史照片','centennial-hall8.webp','centennial-hall8-thumb.webp',2023,'东北大学新闻网','原页未标注开放许可 · 本地展陈',1600,1066,'centennial8');
INSERT INTO content(slug,kind,title,category,sort_year,date_label,body,media_id,published) VALUES ('image-centennial-hall8','image','2023 年东北大学建校百年庆祝大会会场','历史照片',2023,'2023','大会于 2023 年 9 月 16 日在南湖校区刘长春体育馆举行。此图显示体育馆大会主席台和现场观众。','centennial-hall8',1);
INSERT INTO content_source(content_id,source_id) SELECT id,'centennial8' FROM content WHERE slug='image-centennial-hall8' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='centennial8');
INSERT INTO media(id,title,category,filename,thumbnail,display_year,credit,license_label,width_px,height_px,source_id) VALUES ('centennial-audience8','东北大学建校百年庆祝大会会场全景','历史照片','centennial-audience8.webp','centennial-audience8-thumb.webp',2023,'东北大学新闻网','原页未标注开放许可 · 本地展陈',1270,846,'centennial8');
INSERT INTO content(slug,kind,title,category,sort_year,date_label,body,media_id,published) VALUES ('image-centennial-audience8','image','东北大学建校百年庆祝大会会场全景','历史照片',2023,'2023','东北大学官方大会报道所刊会场照片，画面可见刘长春体育馆的观众席与主席台。','centennial-audience8',1);
INSERT INTO content_source(content_id,source_id) SELECT id,'centennial8' FROM content WHERE slug='image-centennial-audience8' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='centennial8');
INSERT INTO media(id,title,category,filename,thumbnail,display_year,credit,license_label,width_px,height_px,source_id) VALUES ('chai-centennial8','柴天佑在东北大学建校百年庆祝大会上代表教师发言','人物影像','chai-centennial8.webp','chai-centennial8-thumb.webp',2023,'东北大学新闻网','原页未标注开放许可 · 本地展陈',1600,1066,'centennial8');
INSERT INTO content(slug,kind,title,category,sort_year,date_label,body,media_id,published) VALUES ('image-chai-centennial8','image','柴天佑在东北大学建校百年庆祝大会上代表教师发言','人物影像',2023,'2023','校方原报道将此照片放在柴天佑代表教师发言的段落前，活动地点为刘长春体育馆。','chai-centennial8',1);
INSERT INTO content_source(content_id,source_id) SELECT id,'centennial8' FROM content WHERE slug='image-chai-centennial8' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='centennial8');
INSERT INTO media(id,title,category,filename,thumbnail,display_year,credit,license_label,width_px,height_px,source_id) VALUES ('software-group8','东北大学早期计算机网络工程研究室','历史照片','software-group8.webp','software-group8-thumb.webp',NULL,'东北大学新闻网／人民网','原页未标注开放许可 · 本地展陈',614,409,'software8');
INSERT INTO content(slug,kind,title,category,sort_year,date_label,body,media_id,published) VALUES ('image-software-group8','image','东北大学早期计算机网络工程研究室','历史照片',NULL,'','东北大学校史专题的图注明确标注为计算机网络工程研究室。原页未标明具体拍摄日期和画面中人员姓名。','software-group8',1);
INSERT INTO content_source(content_id,source_id) SELECT id,'software8' FROM content WHERE slug='image-software-group8' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='software8');
INSERT INTO media(id,title,category,filename,thumbnail,display_year,credit,license_label,width_px,height_px,source_id) VALUES ('university-science-park8','东北工学院大学科学园创建活动','历史照片','university-science-park8.webp','university-science-park8-thumb.webp',1990,'东北大学新闻网／人民网','原页未标注开放许可 · 本地展陈',1512,1005,'software8');
INSERT INTO content(slug,kind,title,category,sort_year,date_label,body,media_id,published) VALUES ('image-university-science-park8','image','东北工学院大学科学园创建活动','历史照片',1990,'1990','原页将影像标为 1990 年 1 月创建大学科学园，用于说明计算机研究人员走向产学研合作的环境。','university-science-park8',1);
INSERT INTO content_source(content_id,source_id) SELECT id,'software8' FROM content WHERE slug='image-university-science-park8' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='software8');
-- proposal, cover: 没有证实的议案影像，移去两年后的校印
UPDATE content SET media_id=NULL WHERE slug='proposal' AND media_id='founding-seal';
-- proposal, 1: 校印已在创校条目显示
UPDATE story_section SET media_id=NULL WHERE media_id='founding-seal' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='proposal');
-- proposal, 2: 北陵奠基照移回后续建校条目
UPDATE story_section SET media_id=NULL WHERE media_id='foundation' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='proposal');
-- preparation, cover: 开学典礼属于次年
UPDATE content SET media_id=NULL WHERE slug='preparation' AND media_id='opening-ceremony';
-- preparation, 1: 照片对应开学典礼，不对应筹备机构
UPDATE story_section SET media_id=NULL WHERE media_id='opening-ceremony' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='preparation');
-- preparation, 2: 奠基照属于次年校园建设
UPDATE story_section SET media_id=NULL WHERE media_id='foundation' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='preparation');
-- founding, cover: 学校印信比 7 月奠基更接近 4 月建校主题
UPDATE content SET media_id='founding-seal' WHERE slug='founding' AND media_id='foundation';
-- founding, 1: 校印移到专题首图，避免在筹备阶段重复出现
UPDATE story_section SET media_id=NULL WHERE media_id='founding-seal' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='founding');
-- founding, 5: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='foundation' AND ordinal_no=5 AND content_id=(SELECT id FROM content WHERE slug='founding');
-- beiling-start, 3: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='foundation' AND ordinal_no=3 AND content_id=(SELECT id FROM content WHERE slug='beiling-start');
-- workshop, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='neu-workshop' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='workshop');
-- workshop, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='neu-workshop' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='workshop');
-- architecture, 1: 少年自拍与 1928 年建筑学系课堂分属两个时期
UPDATE story_section SET media_id=NULL WHERE media_id='liang-portrait' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='architecture');
-- architecture, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='beiling-survey' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='architecture');
-- architecture, 4: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='liang-slides' AND ordinal_no=4 AND content_id=(SELECT id FROM content WHERE slug='architecture');
-- zhang-president, cover: 在任校长照片，题词保留在有对应说明的段落
UPDATE content SET media_id='zhang-portrait' WHERE slug='zhang-president' AND media_id='zhang-inscription';
-- zhang-president, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='zhang-portrait' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='zhang-president');
-- women-admission, cover: 球队合影保留在体育活动章节
UPDATE content SET media_id=NULL WHERE slug='women-admission' AND media_id='women-team';
-- women-admission, 2: 同一照片留在课堂与体育活动段落
UPDATE story_section SET media_id=NULL WHERE media_id='women-team' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='women-admission');
-- move-north, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='peiping-study' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='move-north');
-- move-north, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='peiping-study' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='move-north');
-- move-north, 3: 西安校门不用于说明北平迁校
UPDATE story_section SET media_id=NULL WHERE media_id='xian-gate' AND ordinal_no=3 AND content_id=(SELECT id FROM content WHERE slug='move-north');
-- move-north, 4: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='peiping-study' AND ordinal_no=4 AND content_id=(SELECT id FROM content WHERE slug='move-north');
-- traffic, cover: 北平夜读照不能辨认东北交通大学师生
UPDATE content SET media_id=NULL WHERE slug='traffic' AND media_id='peiping-study';
-- traffic, 1: 正文保留机构合并年表
UPDATE story_section SET media_id=NULL WHERE media_id='peiping-study' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='traffic');
-- traffic, 2: 夜读照归北平复课条目
UPDATE story_section SET media_id=NULL WHERE media_id='peiping-study' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='traffic');
-- fengyong, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='fengyong-journal' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='fengyong');
-- fengyong, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='fengyong-journal' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='fengyong');
-- dec-nine, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='dec-procession' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='dec-nine');
-- dec-nine, 3: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='dec-procession' AND ordinal_no=3 AND content_id=(SELECT id FROM content WHERE slug='dec-nine');
-- dec-nine, 4: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='dec-monument' AND ordinal_no=4 AND content_id=(SELECT id FROM content WHERE slug='dec-nine');
-- dec-nine, 5: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='dec-monument' AND ordinal_no=5 AND content_id=(SELECT id FROM content WHERE slug='dec-nine');
-- xian-move, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='xian-stone' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='xian-move');
-- kaifeng-office-event, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='kaifeng-office' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='kaifeng-office-event');
-- kaifeng-office-event, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='kaifeng-office' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='kaifeng-office-event');
-- santai-move, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='santai-gate' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='santai-move');
-- santai-move, 2: 现代考察照移回当代旧址介绍
UPDATE story_section SET media_id=NULL WHERE media_id='santai-modern' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='santai-move');
-- santai-move, 4: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='santai-group' AND ordinal_no=4 AND content_id=(SELECT id FROM content WHERE slug='santai-move');
-- northwest, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='west-original' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='northwest');
-- northwest, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='west-original' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='northwest');
-- graduate, cover: 金毓黻肖像不能作为研究室场景
UPDATE content SET media_id=NULL WHERE slug='graduate' AND media_id='jin-yufu-portrait';
-- graduate, 1: 后来的报纸版面归金毓黻传记与相关资料
UPDATE story_section SET media_id=NULL WHERE media_id='jin-diary-article' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='graduate');
-- return-shenyang, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='beiling-repair' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='return-shenyang');
-- shenyang-tech, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='nit-lineage' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='shenyang-tech');
-- shenyang-tech, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='nit-lineage' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='shenyang-tech');
-- nit, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='nit-departments' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='nit');
-- automation-start, cover: 工程师人物照归人物页，既有研讨照在介绍学科传承处展示
UPDATE content SET media_id=NULL WHERE slug='automation-start' AND media_id='lang-portrait';
-- automation-start, 1: 研讨影像只用于技术传承段落
UPDATE story_section SET media_id=NULL WHERE media_id='lang-work' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='automation-start');
-- computer-demo, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='early-compute' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='computer-demo');
-- national-key, cover: 1950 年院系表与 1960 年重点大学认定是不同文件
UPDATE content SET media_id=NULL WHERE slug='national-key' AND media_id='nit-departments';
-- national-key, 1: 院系表可从东北工学院展品进入
UPDATE story_section SET media_id=NULL WHERE media_id='nit-departments' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='national-key');
-- national-key, 2: 用正文说明此前工科基础，不附带早期表格图
UPDATE story_section SET media_id=NULL WHERE media_id='nit-departments' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='national-key');
-- qin-branch, cover: 当代分校校园照片归地点页及后续发展段
UPDATE content SET media_id=NULL WHERE slug='qin-branch' AND media_id='qin-campus-photo';
-- qin-branch, 1: 现代示意图移到秦皇岛分校的地点介绍
UPDATE story_section SET media_id=NULL WHERE media_id='qin-campus-map' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='qin-branch');
-- neusoft-start, cover: 改用校方标注的早期研究室照片
UPDATE content SET media_id='software-group8' WHERE slug='neusoft-start' AND media_id='liu-jiren-portrait';
-- neusoft-start, 1: 1958 样机照归计算机样机条目
UPDATE story_section SET media_id=NULL WHERE media_id='early-compute' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='neusoft-start');
-- neusoft-start, 2: 校方标注的科学园创建活动
UPDATE story_section SET media_id='university-science-park8' WHERE media_id='liu-jiren-portrait' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='neusoft-start');
-- rename, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='rename-letter' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='rename');
-- rename, 2: 普通校园喷泉不用于表现复名
UPDATE story_section SET media_id=NULL WHERE media_id='south-fountain' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='rename');
-- gold, cover: 后来的黄金班合影移到后续教育段
UPDATE content SET media_id=NULL WHERE slug='gold' AND media_id='gold-study-group';
-- gold, 1: 学校合并的年份由章程和教育部记录说明
UPDATE story_section SET media_id=NULL WHERE media_id='gold-study-group' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='gold');
-- moe, cover: 2002 年签约照片只在后续共建章节使用
UPDATE content SET media_id=NULL WHERE slug='moe' AND media_id='moe-cooperation';
-- moe, 1: 1998 年划转用政策来源承载
UPDATE story_section SET media_id=NULL WHERE media_id='moe-cooperation' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='moe');
-- hunnan-start, 1: 奠基图留在地点史，不能放在 2014 入驻段
UPDATE story_section SET media_id=NULL WHERE media_id='hunnan-foundation' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='hunnan-start');
-- hunnan-start, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='hunnan-sports-build' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='hunnan-start');
-- first-class, cover: 2018 年后续任务书仪式从 2017 年入选首图移出
UPDATE content SET media_id=NULL WHERE slug='first-class' AND media_id='first-class-targets';
-- first-class, 1: 建设名单与后续签订仪式分开
UPDATE story_section SET media_id=NULL WHERE media_id='first-class-targets' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='first-class');
-- centenary, cover: 替换为庆祝大会当天刘长春体育馆实景
UPDATE content SET media_id='centennial-hall8' WHERE slug='centenary' AND media_id='museum-reopen';
-- centenary, 2: 校史馆揭牌照留作不同活动的补充档案
UPDATE story_section SET media_id=NULL WHERE media_id='museum-reopen' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='centenary');
-- wang-yongjiang, 3: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='foundation' AND ordinal_no=3 AND content_id=(SELECT id FROM content WHERE slug='wang-yongjiang');
-- zhang-xueliang, 3: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='zhang-inscription' AND ordinal_no=3 AND content_id=(SELECT id FROM content WHERE slug='zhang-xueliang');
-- zhang-xueliang, 5: 聘书交接影像对应复名后的名誉校长身份
UPDATE story_section SET media_id='zhang-honor' WHERE media_id='hall-hanqing' AND ordinal_no=5 AND content_id=(SELECT id FROM content WHERE slug='zhang-xueliang');
-- liang, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='beiling-survey' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='liang');
-- liang, 5: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='liang-survey-datong' AND ordinal_no=5 AND content_id=(SELECT id FROM content WHERE slug='liang');
-- lin, 3: 北陵测绘照保留在东大课堂首次出现的位置
UPDATE story_section SET media_id=NULL WHERE media_id='beiling-survey' AND ordinal_no=3 AND content_id=(SELECT id FROM content WHERE slug='lin');
-- liu-changchun, 4: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='zhang-olympic' AND ordinal_no=4 AND content_id=(SELECT id FROM content WHERE slug='liu-changchun');
-- liu-changchun, 5: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='liu-track' AND ordinal_no=5 AND content_id=(SELECT id FROM content WHERE slug='liu-changchun');
-- zang, 2: 1954 年家庭合影移到战后经历一节
UPDATE story_section SET media_id=NULL WHERE media_id='zang-family' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='zang');
-- jin-yufu, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='jin-yufu-portrait' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='jin-yufu');
-- jin-yufu, 3: 未能由集体合影确认照片对应金毓黻在三台与重庆的工作
UPDATE story_section SET media_id=NULL WHERE media_id='santai-group' AND ordinal_no=3 AND content_id=(SELECT id FROM content WHERE slug='jin-yufu');
-- lang, 1: 同组照片只放在师生研讨段
UPDATE story_section SET media_id=NULL WHERE media_id='lang-work' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='lang');
-- lang, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='lang-portrait' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='lang');
-- jin-shuliang, 1: 青年肖像已经放在人物首图，正文聚焦高炉研究
UPDATE story_section SET media_id=NULL WHERE media_id='jin-young' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='jin-shuliang');
-- jin-shuliang, 5: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='jin-class' AND ordinal_no=5 AND content_id=(SELECT id FROM content WHERE slug='jin-shuliang');
-- wang-guodong, 2: 实验室交流照只放在人物首图
UPDATE story_section SET media_id=NULL WHERE media_id='wang-person' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='wang-guodong');
-- chai-tiayou, 1: 段落记述同郎世俊研讨，换为原图注明的研讨照
UPDATE story_section SET media_id='lang-work' WHERE media_id='chai-lab' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='chai-tiayou');
-- chai-tiayou, 2: 办公室照片不能说明研究平台建设
UPDATE story_section SET media_id=NULL WHERE media_id='chai-office' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='chai-tiayou');
-- chai-tiayou, 3: 研讨照片移至对应描述段
UPDATE story_section SET media_id=NULL WHERE media_id='lang-work' AND ordinal_no=3 AND content_id=(SELECT id FROM content WHERE slug='chai-tiayou');
-- liu-jiren, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='liu-jiren-portrait' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='liu-jiren');
-- liu-jiren, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='liu-jiren-portrait' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='liu-jiren');
-- liu-jiren, 3: 早期样机归样机条目，刘积仁页新增本人所属研究室照片
UPDATE story_section SET media_id=NULL WHERE media_id='early-compute' AND ordinal_no=3 AND content_id=(SELECT id FROM content WHERE slug='liu-jiren');
-- dananguan, cover: 未核实典礼发生在该址
UPDATE content SET media_id=NULL WHERE slug='dananguan' AND media_id='opening-ceremony';
-- dananguan, 1: 典礼照归建校
UPDATE story_section SET media_id=NULL WHERE media_id='opening-ceremony' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='dananguan');
-- dananguan, 2: 典礼照归建校
UPDATE story_section SET media_id=NULL WHERE media_id='opening-ceremony' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='dananguan');
-- peiping, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='peiping-study' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='peiping');
-- kaifeng, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='kaifeng-office' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='kaifeng');
-- xian, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='xian-gate' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='xian');
-- santai, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='santai-gate' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='santai');
-- hanqing, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='hall-hanqing' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='hanqing');
-- qinhuangdao, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='qin-campus-map' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='qinhuangdao');
-- xian-replica, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='xian-stone' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='xian-replica');
-- olympic-case, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='liu-suitcase' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='olympic-case');
-- olympic-case, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='liu-suitcase' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='olympic-case');
-- nit-table, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='nit-departments' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='nit-table');
-- weekly, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='journal-scan' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='weekly');
-- weekly, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='journal-scan' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='weekly');
-- rolling, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='rolling-lab' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='rolling');
-- industrial-control, cover: 办公室人物照不能作自动化设备工作场景
UPDATE content SET media_id=NULL WHERE slug='industrial-control' AND media_id='chai-office';
-- industrial-control, 2: 办公室照片回归人物和影像档案
UPDATE story_section SET media_id=NULL WHERE media_id='chai-office' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='industrial-control');
-- aluminum, 1: 肖像只在邱竹贤档案展示，工艺段以正文说明
UPDATE story_section SET media_id=NULL WHERE media_id='qiu-portrait' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='aluminum');
-- aluminum, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='qiu-lab' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='aluminum');
-- steel-industrial, 2: 单张实验照不能证明生产线完成工业验证
UPDATE story_section SET media_id=NULL WHERE media_id='wang-cooling' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='steel-industrial');
-- steel-specimen, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='steel-sample' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='steel-specimen');
-- future-technology, cover: 用批复文件对应获批节点
UPDATE content SET media_id='future-approval' WHERE slug='future-technology' AND media_id='future-lab';
-- future-technology, 1: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='future-approval' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='future-technology');
-- first-light, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='founding-seal' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='first-light');
-- people-stories, 2: 本页已在另一处展示同一张图
UPDATE story_section SET media_id=NULL WHERE media_id='liang-slides' AND ordinal_no=2 AND content_id=(SELECT id FROM content WHERE slug='people-stories');
-- campus-stories, 1: 体育馆照放在对应场馆一节
UPDATE story_section SET media_id=NULL WHERE media_id='liu-arena' AND ordinal_no=1 AND content_id=(SELECT id FROM content WHERE slug='campus-stories');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'地方筹设大学的背景','清末民初，奉天已有师范、文学和实业等专门教育，各类学校承担的培养任务相对独立。1921 年提出联合设立东北大学，涉及奉天、吉林、黑龙江三省的办学协商。东北大学官方校史将 10 月 29 日列为奉天省议会递交议案的日期。此时地方需要讨论经费来源、设置哪些科目以及各校资源如何利用，许多实际条件要到次年筹备时才陆续落实。

议案所说的是建立区域性的高等教育机构。1922 年成立筹备委员会，1923 年颁发并启用学校印信，大学才正式办学。因此，提出议案、设立筹备机构和创校分别是制度形成的三个节点。校史采用 1923 年作为建校年份，1921 年则用于说明筹议的起点。','early',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='proposal' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'early' FROM content WHERE slug='proposal' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='early');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'筹备工作的范围','1922 年 7 月成立大学筹备委员会后，筹备的内容涉及组织架构、办学章程、经费和场地。奉天省已有的教育设施给新学校提供了能够较快投入使用的场所。次年文法、理工分处开学，反映了当时尚未有统一校舍的实际条件。

筹备机构负责把前一年的倡议变为可执行的安排，后续校方才具备招生、聘请教师、启用印信以及营建北陵校舍的条件。对照学校沿革，1922 年的日期应记在筹备阶段。1923 年夏的北陵奠基以及同年秋季的首届开学典礼均属于后来的办学活动。','early',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='preparation' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'early' FROM content WHERE slug='preparation' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='early');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'正式创立后的首届开学典礼','1923 年 4 月，奉天省长公署颁发学校印信，校方以 4 月 26 日为正式成立的日子。同年 10 月 24 日，学校举行首届开学典礼。校方百年专题保存的典礼合影记录了已进入办学阶段的学校。它与 7 月在北陵举行的校舍奠基仪式相隔数月，分别呈现开学活动和校园营建。开学时分科利用既有校址的安排，也说明学校成立和完整校园投入使用分属不同阶段。','founding-detail','opening-ceremony' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='founding' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'founding-detail' FROM content WHERE slug='founding' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='founding-detail');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'北陵校园的早期建筑','学校在北陵建设的校园从交通入口、办公楼到各科教学楼，逐渐具备相对完整的功能。校史资料记载 1925 年前后理工大楼等建筑相继落成，随后更多教学活动移入校舍。理工大楼的外观照片提供了建筑规模与周围场地的直接线索。校门奠基的日期、楼宇落成和不同科系迁入的时间，要分别对照学校年表。

北陵后来还成了建筑学教师开展测绘的地点。早期校园建筑与邻近的清代陵寝有各自的用途和历史，进行旧址辨认时可结合建筑外观、图注和遗产名录判断。','founding-detail','beiling-engineering' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='beiling-start' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'founding-detail' FROM content WHERE slug='beiling-start' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='founding-detail');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'生产、实习和学校管理','校办工厂在 1926 年设立，承担加工、修造和学生实习等任务。学校史料记载，工场规模发展后具备修理机车及制造多类机械的能力。学生在设备旁接触真实尺寸、材料和工序，能观察工程设计在生产条件下如何调整。工厂的活动也使学校课程与地区工业需求发生直接联系。

校史将这一机构列为早期工科实践的重要起点。阅读时可从工厂外景识别场地，再从校刊、工厂文献寻找实际产品与实习安排。校办工厂的组织形态和后来东北工学院的厂校合作有各自的历史条件，两者共同说明校内教育长期重视生产实践。','founding-detail',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='workshop' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'founding-detail' FROM content WHERE slug='workshop' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='founding-detail');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'人才培养与后续建筑史研究','1928 年形成的建筑学系，把建筑设计、制图训练和现场观察纳入大学教育。师生在已有建筑旁练习丈量与描绘，留下了可供后来建筑史研究参考的记录。此后东北大学建筑学系的毕业生分别从事设计、研究和教育，部分进入中国营造学社或在高等学校工作。

梁思成、林徽因离开沈阳之后，继续在更广阔的地区调查古建筑。其后形成的研究与建筑系早期教学在方法上互有联系。清华大学艺术博物馆的文献展把学生作业、现场图纸与晚年的保护研究相接，便于追踪这种教学经验的延续。','liang-exhibit',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='architecture' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'liang-exhibit' FROM content WHERE slug='architecture' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='liang-exhibit');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'在既有校园上扩大办学','1928 年，张学良接替刘尚清兼任东北大学校长。新校长接手时，北陵已经建起部分楼宇，大学具备增加专业和改善教学条件的空间。他任职期间学校继续延聘师资、调整科系并发展校园体育。建筑学系的设立、体育训练的组织及 1928 年首批女生入学，分别说明这一时期的专业、学生生活和生源变化。

学校随后经历九一八事变与迁徙，校务的重点转向维持复课、教师和学生联系。张学良的兼任期横跨这次转折。北陵旧校门属于他接任前已经形成的校园格局，可用来认识他接手的办学空间。','early','beiling-gate-1925' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='zhang-president' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'early' FROM content WHERE slug='zhang-president' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='early');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'招生变动与女性的大学生活','东北大学官方校史将 1928 年 9 月 7 日记为首批女学生入学的重要节点，并记载当年录取 39 人。当时学校正扩展院系和师资，女性获得入学机会，使大学学生群体发生了变化。招生数字说明最初的规模，不能单凭数量推知每个人的专业、课程和毕业去向。

学校留下的女子球术队与教练合影用于呈现女性入校后的集体活动。体育照片可以与校史所载入学记录分开阅读，前者着重在课外生活，后者可以确认招生时间与人数。要进一步了解个人经历，需要查学生名册、学籍或经核实的亲历回忆。','early',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='women-admission' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'early' FROM content WHERE slug='women-admission' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='early');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'复课依赖哪些安排','九一八事变使学校失去稳定的沈阳校舍。师生陆续到达北平后，仍要确定可以上课的场所、重新组织教学并维持同学之间的联络。东北大学数字思政平台的校史回顾记述了校方同北平有关方面的协商，以及宁恩承主持恢复校务的工作。学校能在北平继续运行，取决于多处借用和临时安排。

北平并非整个迁徙过程的终点。此后部分工科课程涉及西安，学校又曾经由开封继续南迁，最后在四川三台办学多年。各院系移动路线并不完全相同，阅读迁校地图时需要注明所指的是校本部、分校还是某个学院。','move',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='move-north' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='move-north' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'并入发生在怎样的办学环境','1932 年 2 月，东北交通大学并入东北大学，随后列为交通学院。官方年表把这次组织变更排在九一八事变后的北平办学阶段。在经费、校舍和师资安排都面临变动时，专门学校以学院的形式并入大学，使部分教学力量可以在新的校务体系下延续。

这项记录首先说明机构关系变动。它并不能证明具体师生在同一日完成迁移，也不能代替交通学院的课程表或学籍记录。现存的东北大学北平夜读照片记录的是复课后的学习生活，无法辨认其中是否为并入的东北交通大学师生。','early',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='traffic' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'early' FROM content WHERE slug='traffic' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='early');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'赴美、参赛和赛后影响','1932 年洛杉矶奥运会前，刘长春在东北大学接受短跑训练，已经参加过国内田径赛事。九一八事变后，日本方面曾试图利用东北运动员的身份进行宣传。刘长春表明自己代表中国参赛的立场，得到张学良和学校的支持，由宋君复等协助筹办赴美行程。长途水路使他到达后能用于恢复和准备的时间很少。

在洛杉矶，他参加了男子短跑预赛，未能进入后续轮次。开幕式入场照记录的是中国代表队公开亮相，竞赛记录则说明他的参赛项目和成绩。刘长春后来继续从事体育教育，东北大学以其名字命名南湖校区的体育馆。体育馆实景属于后来纪念，不是 1932 年奥运现场的图像。','sports',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='olympics' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'sports' FROM content WHERE slug='olympics' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='sports');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'并入前后的办学身份','冯庸大学原是沈阳的一所私立学校。1931 年《冯庸大学月刊》保留了学校当时的名称和编辑组织，早于九一八事变后的合并过程。东北大学官方年表把冯庸大学并入的时间记在 1933 年 7 月。处在迁徙与办学条件变动中，机构合并有助于理解东北高等教育资源如何重新组织。

将月刊与年表对照，可以分别查证并入之前的独立办学和之后的行政关系。刊物封面所见的建筑只能按刊物记录理解，不能据此断定每个院系的迁移地点和并入后的教学安排。','early',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='fengyong' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'early' FROM content WHERE slug='fengyong' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='early');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'西安办学点与学生行动','东北大学在西安设置办学点，与工科先行及其后校务安排相联系。1936 年西安分校校舍成为迁徙路线上的重要节点。一部分工科师生在此继续上课，校方仍须协调留在其他地方的院系和学生。西安时期的活动除了课堂，也包括学生参加当地的抗日请愿。

校门照片可以确认办学点的空间入口，1936 年学生请愿照则直接记录了该阶段的校园群体活动。西安分校后来经历办学调整，工学院的一部分资源参与西北工学院组建，其他院系的路线还要继续和开封、三台等地点对照。','move','xian-march' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='xian-move' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='xian-move' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'手续、授课与再次迁移','西安事变之后，教育行政部门借河南大学校舍设立东北大学办事处，要求部分师生办理报到。校方回顾记载，一些老师未能随即到达，东大的部分学生因此与河南大学同学合班，或由河南大学教师授课。临时办事处承担的是联络、学务及维持教学的多重工作。

照片中的校名标识和门前师生为这段合作提供了直接影像。短期借用河南大学设施并未形成固定的新校园。战事继续发展后，部分师生经开封继续迁移。学校各阶段使用“办事处”“分校”“校址”等不同称谓，应按当时机构的实际用途理解。','move',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='kaifeng-office-event' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='kaifeng-office-event' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'在三台连续办学的八年','1938 年东北大学陆续抵达四川三台。当地提供既有建筑供学校借用，大学利用庙宇、书院等空间组织课堂、礼堂及行政工作。相对稳定的条件使师生得以恢复院系教学，学校也可以开展东北史地经济研究。三台时期的校园由不同建筑组成，日常学习、图书资料和生活空间彼此相连。

学校在 1946 年后分批离开三台。迁返之际师生合影留下了这一办学阶段结束前的集体记录。今天的三台中学等地点保留了这段历史的遗存。现场照片、校友回忆和当年的校务文件可以相互补充，一同用于区分同期活动和后来的纪念。','move',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='santai-move' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='santai-move' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'工学院资源的重新组合','抗战时期，多所高校的工科院系转移到西北，学校面临设备分散、师资紧张和短期校舍不足等问题。1938 年 7 月，相关院系合组国立西北工学院，参与者包括东北大学工学院，以及原国立西北联合大学工学院和焦作工学院等工科力量。中国矿业大学档案馆保存的组建档案适用于核对当时的机构称呼和文件日期。

这一事件是工程教育的组织调整。东北大学其他院系在三台继续办学，学校的主线和工科资源的去向应分开追踪。东北大学本体、西安分校和国立西北工学院在不同阶段承担的职能也有差别，了解这些区别可以避免把所有师生的迁移路线视为同一条。','west-archive',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='northwest' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'west-archive' FROM content WHERE slug='northwest' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='west-archive');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'研究对象与资料工作','东北大学官方年表记载，1940 年 8 月设立东北史地经济研究室，由金毓黻主持。东北的地方历史、地理、经济与文献整理在此进入专门的研究组织。金毓黻长期搜集地方志、史籍与档案，个人积累在战时办学中转化为与学生和其他教师共享的研究材料。研究室和研究生遴选为大学在迁徙时期延续学术培养提供了依据。

《静晤室日记》中的往返记录、讲学和整理史料，可以说明研究如何实际运行。学校后来的研究文章属于对日记和书信的整理，应同 1940 年的校史年表一起引用。','jin-history',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='graduate' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'jin-history' FROM content WHERE slug='graduate' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='jin-history');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'返校过程涉及人员与旧址两条线','抗战胜利后，东北大学不能立即恢复在沈阳全部办学。师生需要分批返回，旧校园也要修理并安排接收。校史以 1946 年作为陆续迁返的节点，之后仍有调整院系、处理建筑和联络校友等工作。离开三台前的合影和返回后修缮北陵的照片，分别记录这段过渡的两端。

恢复办学必须同时具备场地、师资和稳定的招生教学组织。北陵校园的损毁和修复情况只能结合档案与老照片判断。此后东北大学又经历沈阳工学院和东北工学院的组织调整，相关条目应按具体年份逐项阅读。','move',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='return-shenyang' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='return-shenyang' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'北平行动怎样影响西安分校','1935 年 12 月，北平学生发起抗日救亡请愿，东北大学学生参加并参与组织行动。校方的回顾记录了从校园集会、请愿队伍到街头行动的过程。随后北平又发生持续的学生运动，各地学生的声援与行动都需要按城市和日期区分。

东北大学数字思政平台保存的另一张照片记录 1936 年西安分校学生参加请愿游行。该照片和 1935 年北平游行原照应分别标注。两者用来观察学生运动如何在不同办学地点延续，南湖校园后来建成的纪念群雕则对应学校传承此段历史的方式。','dec','xian-march' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='dec-nine' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'dec' FROM content WHERE slug='dec-nine' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='dec');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'1949 年沈阳的工业教育重组','1949 年，部分原东北大学理工科师生返回东北。东北行政委员会随后组织沈阳工学院，以此前的工科办学力量为基础，并吸收工业专门教育资源。最初所用的场地位于沈阳铁西一带。学校在当年秋季开学，优先承担工业恢复所需的工程教育。

沈阳工学院只存在于这一段过渡时期。1950 年它和抚顺矿业专科学校、鞍山工业专科学校合组，学校定名东北工学院。校史中的形成图记录前后几所学校之间的承继关系，可同开学记录、院系设置表和南湖建校资料核对。','nanhu',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='shenyang-tech' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'nanhu' FROM content WHERE slug='shenyang-tech' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='nanhu');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'由重新设校到院系组织','东北工学院于 1950 年 8 月定名，办学面向矿业、冶金和机械电气等工业需要，靳树梁任首任院长。学校既接续沈阳工学院的师资，也吸收抚顺、鞍山的工矿教育资源。院系设置表记录的是合组早期的教学组织，后续院校和专业调整会改变这些名称。

新校园在沈阳长沼湖一带建设。在迁入南湖之前，学校已经运行教学，校名、院系和校址分别经历调整。因此东北工学院成立并不是随着南湖校门建成才开始，相关日期需要分开记载。','nanhu',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='nit' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'nanhu' FROM content WHERE slug='nit' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='nanhu');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'校舍工程如何分阶段推进','1951 年学校开始推进南湖校园建设。选址位于当时的长沼湖东南一带，要同时规划主楼、教学学馆、学生宿舍和日常生活设施。师生参与早期建设，部分工地照片保留了清理场地、搬运材料和修建道路的记录。入学与授课并未等待所有校园工程完工。

校史记载全校到 1956 年暑期才完成向南湖的迁移。建筑学馆、采矿学馆、冶金学馆及机电学馆在校园内对应具体学科。它们分别承担实验、绘图与课堂教学的需求，也让早期校园的平面组织保留了工业教育的特点。','nanhu',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='nanhu-start' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'nanhu' FROM content WHERE slug='nanhu-start' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='nanhu');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'从电气设备到生产过程的控制','东北工学院面向工矿企业设置工业电气化相关专业。郎世俊等教师将电机、供电、运行控制及工程实践放入专业训练，学生需要理解单台设备怎样在电网和生产线中运行。厂矿现场为实习、课程设计和科研课题提供了可观察的条件。

这一专业随后在自动控制与信息技术方向发展。不同校史材料对筹办、创建、正式列入专业目录的年份采用不同口径，信息学院展厅将 1952 年作为主持创建的起点，本馆年表的节点对应 1950 年代初的办学阶段。专业沿革不宜用一张设备合影去判定具体设立日。','lang-educator',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='automation-start' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'lang-educator' FROM content WHERE slug='automation-start' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='lang-educator');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'样机与计算机学科的发展','1958 年东北工学院研制数字计算机样机。数字计算依赖离散状态表达与处理数据，与同时期院系尝试的模拟电子计算机应分开叙述。样机照片保留了早期设备的规模和组织形态，硬件性能、装置名称及后来用途仍需结合学校资料核查。

信息学院的校史展厅把计算机专业的建立以及首批学生的培养列为后续节点。从研制设备到形成专业，学校要同时积累教师、实验条件、课程与长期应用课题。早期样机映射的是这一学科的技术基础，后来校内软件工程研究及产业合作还经历了数十年的教学和研究积累。','compute',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='computer-demo' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'compute' FROM content WHERE slug='computer-demo' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='compute');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'全国重点大学身份的历史语境','1960 年，东北工学院列入全国重点大学。将这一节点放在 1950 年代工科资源重组与南湖校区建设之后，可以看出它所处的制度阶段。当时东北工学院已形成面向重工业的教学与研究组织，拥有多个工矿相关专业。学校章程将列入重点大学作为历史沿革中的独立事件。

全国重点大学身份与 1990 年代之后的国家重点建设项目、2017 年以后的一流大学建设制度分属不同时期。三者的认定方式和工作目标各不相同。1950 年院系设置表可以用来理解学校当时的工科基础，不能当作 1960 年认定名单。','charter',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='national-key' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'charter' FROM content WHERE slug='national-key' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='charter');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'分院的设立与名称沿革','1987 年，经原国家教委和冶金工业部批准，东北工学院设立秦皇岛分院，使办学从沈阳延伸到河北秦皇岛。分院设立属于当时的组织决定，校舍建设、专业布局和校园生活在以后逐步形成。

1993 年东北工学院恢复东北大学校名，秦皇岛分院随之改称东北大学秦皇岛分校。1998 年分校随东北大学划归教育部直属。分校公布的校史沿革可用于核对三个制度节点，当代照片和布局图体现的是办学发展之后的空间状况。','neuq-intro8',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='qin-branch' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'neuq-intro8' FROM content WHERE slug='qin-branch' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='neuq-intro8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'软件科研转入应用的过程','东北工学院长期建立计算机专业和应用研究条件。1988 年，刘积仁与校内青年教师组织计算机网络和软件工程研究工作，从小型的研究团队起步。团队尝试把专业研究用于客户需求和工程实施，随后参与国际合作。1991 年是东软创业与企业化合作的重要年份，校内研究室的起点早于这个时间。

从研究室到企业涉及工作方式的变化。研究成果需要经过开发、安装、交付和维护，团队也要建立持续培训和与客户沟通的能力。学校的计算机教育提供了人才与研究基础。读这段历史时，创办研究室、开始商业合作及后续机构成立应分别记录。','software8',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='neusoft-start' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'software8' FROM content WHERE slug='neusoft-start' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='software8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'文件、校友与校名恢复','1993 年 3 月 8 日，国家教委批准东北工学院恢复东北大学校名。此前校友和学校已长期讨论复名事宜，复名经过及校友组织的相关活动见东北大学校史专题。复名文件确认了行政决定与具体日期，同年的名誉校长聘书则记录了学校和早期校长之间的后续联系。

校名恢复使建校历史与学校名称重新联系起来。南湖校园、工科传统和既有的师生组织仍经历后续调整，院系扩展及主管关系划转都发生在复名之后。校名变化不等同于校园搬迁或新设大学。','refname',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='rename' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'refname' FROM content WHERE slug='rename' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='refname');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'合并公示与院系衔接','1997 年 1 月，沈阳黄金学院并入东北大学，学校章程和教育部汇总的高校合并资料都记录了这次调整。学校在复名后扩展了原有办学组成，原学院的师资、专业和教学资源需要进入东北大学的管理框架。通过学科沿革可以进一步观察资源、地质、冶金等相关专业如何发展。

合并的时间与后来的专业调整、人才培养合作各有资料来源。2022 级黄金班合影记录的是学校后来同企业联合培养学生的活动。用于考察 1997 年并入本身的依据是学校章程、教育部名单和相关院系的沿革材料。','gold-record8',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='gold' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'gold-record8' FROM content WHERE slug='gold' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='gold-record8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'主管关系改变及办学安排','1998 年，东北大学由原冶金工业部所属高校划转为教育部直属高校。调整属于当时部门所属高校管理体制的变化，与学校 1993 年复名和 1997 年合并沈阳黄金学院为不同事项。教育部后公布的管理实施意见同时规定相关学校与省级人民政府共建共管，学校后续也与辽宁省、沈阳市开展共建。

后续协议可以说明学校和地方如何协作，却不能据此核定划转当时的具体时间。学校章程记录划转月份，管理实施意见可以用来了解调整的制度背景。将这两份材料对读，比采用后来签约现场的照片更便于核对制度沿革。','moe-direct8',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='moe' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'moe-direct8' FROM content WHERE slug='moe' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='moe-direct8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'从开工到教学空间启用','浑南校区的筹备、设计和开工形成于启用之前。校方在 2012 年举行奠基活动，教学、体育、宿舍和服务设施随后建设。在 2014 年开始使用后，人员和课程分期进入新校区，教学与生活仍依赖设施同步投入。

筹建报道中出现的踏勘、奠基和施工照片，其时间早于教学场地正式启用。浑南校区的使用情况还可以通过不同学院迁入和设施开放记录来辨别。校区远景适合介绍整个校园格局，不能用来确定哪一座楼在哪一天启用。','hunnan',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='hunnan-start' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'hunnan' FROM content WHERE slug='hunnan-start' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='hunnan');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'首轮公布、建设任务及后续阶段','2017 年 9 月，教育部、财政部、国家发展改革委公布首轮世界一流大学和一流学科建设高校及建设学科名单，东北大学列入。名单为入选节点提供直接证据。学校随后制定建设方案并推动目标任务落实，形成从名单公布到校内执行的一系列活动。

这项建设与此前的“211 工程”“985 工程”属于不同政策阶段。首轮和后续轮次也各有正式名单。学校 2018 年的任务书签订说明方案进入执行阶段，需要同 2017 年的公布文件分开阅读。','moe-list8',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='first-class' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'moe-list8' FROM content WHERE slug='first-class' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='moe-list8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'大会时间、地点和主要环节','2023 年 9 月 16 日上午，东北大学建校 100 周年庆祝大会在南湖校区刘长春体育馆举行。当天学校发布现场报道，记录了致辞、各方代表发言、校友和师生共同参加等环节。馆内采用同一报道所刊大会照片，可以对应大会的现场与地点。

这一节点以创校时间 1923 年为计年起点。百年校庆同期还包括校史馆展陈、院系交流及文艺活动等工作。活动的用途和举办地点各异，校史馆揭牌应以校史馆报道为准，庆祝大会的照片与文字则对应体育馆会场。','centennial8',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='centenary' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'centennial8' FROM content WHERE slug='centenary' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='centennial8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'试验材料怎样进入生产环境','校方轧制实验室专题记载，东北大学与钢铁生产及下游用钢企业合作，把轧制和冷却的试验方法带到工业生产条件中验证。钢材性能既和成分有关，也会随着变形、温度和冷却历史变化。样品试验需要比较材料组织与强度等指标，再在生产线上检查能否重复实现要求。

2002 年的合作是由实验室向生产转化的重要节点。控制冷却照片说明实验环节，展出的钢材样品显示材料实物。评价工业应用还须看合作文件、过程稳定性与实际使用材料。不能把试制样品的外观或单一次实验直接解读为生产规模。','roll',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='steel-industrial' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'roll' FROM content WHERE slug='steel-industrial' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='roll');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'首批名单与东北大学的培养方向','2021 年 5 月，教育部办公厅公布首批未来技术学院名单，东北大学入选。名单确认建设资格，学校专题则说明校内建设依托信息学科，围绕未来工业智能探索交叉培养、项目实践与校企合作。学生的课程与实践工作随学院建设逐步开展。

教学活动、校企实验室和研究生实验班的影像能说明后续执行。它们分属不同项目，也不发生在公布首批名单的同一天。档案页以批复文件对应获批事件，其他照片放在解释课程和实验室建设的章节。','moe-future8',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='future-technology' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'moe-future8' FROM content WHERE slug='future-technology' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='moe-future8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'任期与早期办学条件','王永江是东北大学筹建和创办阶段的主要人物之一。东北大学历任领导名单将他兼任校长的时间列为 1923 年 4 月至 1927 年 10 月。学校成立时利用原有教育设施办学，随后在北陵建设校园。王永江任内的校务工作，与争取办学经费、筹建校舍以及安排各科教学相伴进行。

他为学校题写的“知行合一”后来成为东大校训形成过程的一条线索。创校史既包含校长、筹备机构和经费的制度安排，也包含教学从分处开始到集中使用新校园的物质条件。题字、印章和奠基照片因此各自承担不同的史料功能。','leaders',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='wang-yongjiang' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'leaders' FROM content WHERE slug='wang-yongjiang' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='leaders');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'兼任校长与恢复校名后的联系','学校历任领导名单记载，张学良自 1928 年 8 月至 1937 年 1 月兼任东北大学校长。在沈阳阶段，他支持扩充校舍和科系、延聘师资及发展体育。九一八事变改变办学环境后，工作重心转向协助学校复课并维系教育活动。他资助刘长春赴奥运会的经过有单独的校方体育专题与合影可以查核。

1993 年学校复名，同年张学良担任名誉校长。学校历史中的这两段关系有不同的背景和职务。早期题词、赴奥运前合影和 1993 年聘书分别对应在校活动、参赛支持与复名后的联系。','leaders',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='zhang-xueliang' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'leaders' FROM content WHERE slug='zhang-xueliang' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='leaders');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'建筑教育、田野调查和保护工作','梁思成的专业经历涵盖建筑教育、古代建筑测绘、建筑史研究和文化遗产保护。1920 年代在美国接受建筑训练后，他于 1928 年回国，在东北大学主持建筑学系早期教学。制图、现场测量和不同建筑实例的比较是他从事建筑研究的基础。北陵照片呈现的是早期现场工作，随后在大同等地进行的调查属于中国营造学社阶段。

清华大学艺术博物馆的文献展可用于核查课程作业、测绘图、研究手稿和后来的保护规划。将这些材料按年代排列，可以看到沈阳时期的课程经历怎样与古建筑研究和后来的清华建筑教育形成联系。','liang-exhibit',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='liang' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'liang-exhibit' FROM content WHERE slug='liang' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='liang-exhibit');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'从宾大求学到中国建筑史研究','林徽因于 1924 年赴美国宾夕法尼亚大学。她登记在美术系，同时修读建筑课程。校方的性别限制影响了她能够注册的专业，宾夕法尼亚大学后来追授其建筑学学士学位。回国后，她在东北大学参与建筑教学和实地测绘。学校记载的 1929 年校徽设计则体现了她在建筑工作之外的校园视觉实践。

1930 年代以后，她参与中国营造学社的调查，与团队整理不同地区的古建筑资料。考察工作依赖实地观察、尺寸记录、图纸和文件的对照。她晚年参与清华建筑教育及公共设计，和在东北大学任教的时段应分开记录。不同阶段的照片经过图注核对后，才能与她的具体工作相配。','lin-program8',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='lin' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'lin-program8' FROM content WHERE slug='lin' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='lin-program8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'运动生涯与后来的体育教育','刘长春成长于辽宁，在成为大学生以前已显现短跑能力。进入东北大学后，他接受有组织的田径训练并参加国内比赛。1932 年赴洛杉矶参赛使他与中国早期参加奥运会的历史相联系。把参赛前的校园训练、旅途和预赛成绩分别记录，有助于了解代表资格如何落实到实际的竞赛活动。

赛后刘长春继续从事体育工作。他在校史中的地位有多种材料支持，包括学校体育专修科的记录、奥运会照片、行李物件及后来以他命名的体育馆。前两类与运动生涯直接相关，实物和纪念场馆则为了解个人生活和学校体育传统提供线索。','sports',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='liu-changchun' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'sports' FROM content WHERE slug='liu-changchun' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='sports');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'战后经历与家属记录','臧启芳生于 1894 年，卒于 1962 年。据家属回忆，他早年赴美国学习，回国后从事教育和校务工作，也译介经济思想与市政方面的著作。他在东北大学的职务横跨战时迁校及返沈阶段。校方历任领导表将代理和担任校长合记于 1937 年 1 月至 1947 年 4 月。阅读任期时，仍需区分代理与正式出任。

三台时期，在地方支持下，学校编排各科教学并维持文献研究。此后臧启芳结束在东北大学的任职。家属提供的 1954 年台湾合影只记录战后家庭生活，照片原注明示他在左二，不能用来表现抗战中的校务场景。','zang-author8','zang-family' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='zang' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'zang-author8' FROM content WHERE slug='zang' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='zang-author8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'文献编目、历史研究与著述','金毓黻生于 1887 年，卒于 1962 年，辽宁辽阳人。早年毕业于北京大学，曾在东北地方行政、教育与文献机构工作，有机会接触史籍、地方志和碑刻。其后研究工作既包括整理与编印文献，也包括据不同材料考证历史地理和区域沿革。《辽海丛书》《渤海国志长编》可以作为这两类工作的代表。

他在抗战时期先后参与不同学校的授课和研究，东北大学三台时期的研究室是其中重要一站。日记和书信记录了讲学、处理文献和在不同地点之间往返的情况。研究者可据此查证具体活动，但事务性记录与后来整理出版的史学著作具有不同用途。','jin-cssn',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='jin-yufu' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'jin-cssn' FROM content WHERE slug='jin-yufu' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='jin-cssn');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'从战时工程师到工业自动化教师','郎世俊于 1930 年代进入清华大学学习电机工程。抗战期间，他在重庆大渡口钢铁厂从事供水、电气和机电设备工作，参与保障生产设施运行。设备改造、排查故障及恢复生产的经验，使工程现场成为他后来理解自动化问题的直接来源。

到东北工学院后，他参与建设工业电气化专业，推动自动化教学和控制研究走向工厂。东北大学教育家专题还记载他后来利用微型计算机开展控制试验。教学、工程现场与计算技术在他的经历中有先后次序，伏案照和师生研讨照分别记录研究与交流，不能单独用来推定某台设备的设计者。','lang-educator','lang-desk' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='lang' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'lang-educator' FROM content WHERE slug='lang' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='lang-educator');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'战时炼铁和新中国冶金研究','靳树梁早年学习采冶，长期从事钢铁工业工程工作。抗战期间，他参与把钢铁厂的设备与人员转移至重庆大渡口，并参与规划高炉生产。战时的设备搬迁和炉子布置，既依靠冶金知识，也受运输、材料和施工条件限制。生产运行后，还要根据具体炉况调整工艺。

1950 年任东北工学院首任院长后，他继续面对实际生产难题，在学校组织教师研究高炉炼铁及复杂矿料利用。厂校合作使现场工况进入教学与实验。有关初稿讨论的照片说明课题如何被整理成专业教材，参与考试、授课的照片则保留了研究人员同时承担教学的情况。','educator-jin',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='jin-shuliang' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'educator-jin' FROM content WHERE slug='jin-shuliang' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='educator-jin');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'有色冶金研究的技术方向','邱竹贤生于 1921 年，卒于 2006 年。1943 年毕业于交通大学唐山工程学院，先在冶炼企业工作，随后参与铝冶金生产和技术培训。1950 年，他在抚顺铝厂讲授铝电解并组织教材。1955 年进入东北工学院，工业经验由此进入有色金属冶金的教学与科研组织。

他的研究涉及铝电解槽、低温电解、熔盐界面现象和工艺节能。实际生产需要同时兼顾能耗、材料耐久性、槽内稳定性与成品质量，单项实验指标还要经过生产条件检验。校方专题记载的锂盐阳极糊节能技术和铝电解教材，分别呈现成果转化及专业培养两个方面。1995 年他当选中国工程院院士。','qiu',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='qiu-zhuxian' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'qiu' FROM content WHERE slug='qiu-zhuxian' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='qiu');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'从轧制实验到材料工程','王国栋 1942 年出生，毕业于东北工学院，后在东北大学从事轧制研究与教学，2005 年当选中国工程院院士。其研究涉及钢铁材料的轧制理论、工艺自动化与生产过程的数字化。材料被热加工时，压下量、轧制温度、速度和冷却方式共同影响内部组织与性能，因此轧机既是成形设备，也是控制材料组织的手段。

他的团队在学校实验室与企业生产线之间开展研究，将测量、工艺控制与现场应用联系起来。实验室考察钢板在控制冷却条件下的变化，后续试验还要判断同样工艺能否在较大规模下稳定复现。人物合影和实验样品各对应部分过程，工业应用应以具体课题、生产和合作资料为依据。','img-wang-person',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='wang-guodong' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'img-wang-person' FROM content WHERE slug='wang-guodong' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='img-wang-person');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'多变量控制、工程应用与团队建设','柴天佑曾在工厂工作，1980 年进入东北工学院自控系，师从郎世俊，1985 年获工学博士学位并留校任教，2003 年当选中国工程院院士。他研究的多变量自适应控制，面向输入和输出彼此影响且工况会变化的系统。研究先建立可计算的问题，再通过仿真、装置和生产反馈验证控制办法。

团队逐步把理论研究同工业软件、优化控制和企业项目结合，研究方向扩展到流程工业综合自动化。学校后来建设相应的重点实验室。2023 年建校百年庆祝大会上，柴天佑作为教师代表发言。活动照片放在这个生涯节点，可以与其大学任教、科研和长期学科建设的档案相互印证。','chai','chai-centennial8' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='chai-tiayou' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'chai' FROM content WHERE slug='chai-tiayou' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='chai');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'早期团队和应用课题','刘积仁在东北工学院学习计算机应用，后留校开展软件与网络研究。1988 年，在导师李华天支持下，他与赵宏、刘晓铭组织计算机网络工程研究室。校方专文记载，团队曾围绕工业调度和网络管理软件开展开发，成果需要在实际工厂完成调试。这种工作把软件需求、设备连接和工业过程结合起来。

1991 年是企业合作与创业的重要节点。进一步扩展涉及软件工程的产品化、项目服务与团队建设。人物档案将他的学业、校内研究和企业发展分别记述，便于读者理解人才培养、技术积累以及市场协作对于早期软件产业分别起到的作用。','software8','software-group8' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='liu-jiren' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'software8' FROM content WHERE slug='liu-jiren' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='software8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'北陵校区的位置与格局','东北大学的北陵旧址在沈阳北部，营建始于 1923 年。早期使用北陵附近土地建设校门、教学楼、办公楼及配套设施。到 1925 年前后，校史已能查到理工大楼、校门等建筑记录。具体院系的迁入分阶段推进，理工和文法先后使用新校舍。校史照片所示的教学楼、办公楼和校门不是同一幢建筑。

1931 年以后学校迁离沈阳，使旧校区的利用中断。抗战胜利后，返回的师生对校舍进行修复。校方保存的修缮照片与后来公布的文物保护范围，分别记录恢复办学的工作和今天对旧址的识别。附近的北陵古建筑曾被师生用于测绘，应与东北大学自己的校舍照片分开辨认。','founding-detail','beiling-engineering' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='beiling' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'founding-detail' FROM content WHERE slug='beiling' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='founding-detail');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'早期教学地点及其功能','大南关位于沈阳旧城南部。东北大学开办之初，尚无可以让各科同时迁入的统一校园，文法教学利用大南关一带既有教育设施开展。学校文法学院沿革用早期文法教育的机构变化说明这一阶段，校方创校史则把分科使用不同旧址和北陵新校舍建设合在同一条时间线上。

当时的旧址主要承担教室和院系运行功能，校务组织、校舍工程与授课可发生在不同地点。后来部分院系逐步迁至北陵，形成南北办学点向较集中校园过渡的格局。该名称对应早期办学空间及街区位置。街区名称、典礼记录和北陵建筑照片都不能单独用来判定某张校舍外观照拍摄于大南关。','wfxy',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='dananguan' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'wfxy' FROM content WHERE slug='dananguan' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='wfxy');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'1931 年以后的北平教学网络','九一八事变后，失去原校舍的东北大学教师与学生陆续向北平汇集。北平段的址名指向当时利用当地场地组织课程和校务的若干办学点，活动不集中在单一校园。校方回顾记述，校长和有关人员同当地方面协商，负责校务的人员组织恢复授课，借用空间使教学延续。

夜间学习的照片记录复课后学生的实际生活，有助于理解当时教学条件。1935 年一二·九运动中的游行照片则记录街头行动。它们同属北平阶段，却对应课堂生活和学生运动的两种活动。以后西安分校、开封办事处及三台校址陆续承担办学任务，北平也是追踪之后迁移路线的起点。','move',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='peiping' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='peiping' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'开封办事处与河南大学','开封办事处设在河南大学设施内，承担短期联络、办理学生报到和安排课程等工作。西安事变后校务发生变化，部分师生按要求到开封。由于有些教师未能立即到达，部分学生和河南大学学生合班，或由河南大学教师接续授课。这一安排依赖两校在人员、课务与空间上的协作。

东北大学与河南大学另有早于办事处的借读关系，也有学生此后留在当地。校史中的合影标注为部分东大师生在办事处前留影，适用于识别当时的联络点。开封阶段持续时间有限，学校其他地点的师生和后续转移路线要结合各地档案分别查证。','move',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='kaifeng' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='kaifeng' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'西安办学点的形成及遗存','东北大学在战时曾在西安安排部分工科师生学习，1936 年西安分校新校舍成为该阶段的一处重要空间。校门影像可以帮助辨认分校入口。与这处办学点同时存在的还有其他地点的学校组织，需要沿年表判断当时哪些院系在西安、何时开始教学。

校史馆展示的奠基石仿制件保留了题文信息，可与校门老照互证分校建设的历史，但两种材料都不能单独说明后来所有师生的去向。1938 年，原东北大学工学院参与组建国立西北工学院。有关合组文件以及东北大学在三台继续办学的资料，分别说明工科资源调整与学校其他院系的路线。','move','xian-stone' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='xian' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='xian' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'借用建筑、教学空间和地方协作','1938 年学校迁至四川三台，利用城内原有建筑组织教学与校务。各处承担的功能不同，部分旧建筑用作课室、办公场所和礼堂，师生还要依托当地条件解决住宿以及日常生活。校史报道和地方学校的回顾记录了地方协助为持续办学提供的条件。

三台时期的东北大学保有教师与学生组织，并开展以东北文献为对象的史地经济研究。离开前的教职员合影所示为一个经过多年维持的教学共同体。今天参观三台遗存时，应区分原址、后来的学校建筑、建筑残存部分及防空设施。现代走访照片主要用于辨识今天的地点。','sicnu','santai-group' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='santai' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'sicnu' FROM content WHERE slug='santai' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='sicnu');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'校园营建与办学空间演变','南湖校区是东北工学院时期在沈阳长沼湖东南一带建设的校园。1951 年开始推进建设，学校到 1956 年暑期完成整体迁入。校园按教学、实验和生活功能布置，建筑、冶金、采矿与机电学馆体现出当时的工科结构。信息学馆所在的主楼区域和各处宿舍也形成了校园日常生活的路径。

东北工学院在 1993 年恢复东北大学校名后，南湖校区继续使用，新校舍、会堂和体育设施先后融入原有格局。今天可结合旧门照、学馆照片及宿舍修缮记录辨认历史建筑。照片拍摄时间并不等于建筑始建年代，旧门、主楼、体育馆也各有自身沿革。','nanhu',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='nanhu' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'nanhu' FROM content WHERE slug='nanhu' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='nanhu');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'建筑名称、校园位置和纪念意义','汉卿会堂位于东北大学南湖校区，名称和张学良的字相联系。校方复名专题把这处会堂放在学校与老校长、校友保持联系的历史中介绍。建筑今天承担的功能可以从实景、会务与学校活动记录了解，校名恢复及名誉校长聘任的时间则要看相应文件。

校园会堂提供举办会议、讲座及各类集体活动的公共空间。它作为校史建筑的价值在于学校怎样通过场所和命名留存记忆。会堂外景能辨认建筑，但不能证明特定仪式在此举办。涉及 1993 年复名时，应同时参照复名批准文件和当年校友活动记录。','refname',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='hanqing' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'refname' FROM content WHERE slug='hanqing' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='refname');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'建设阶段与校园功能','浑南校区位于沈阳浑南。东北大学以新校区扩展教学、科研及生活空间，2012 年举办奠基活动，2014 年开始使用。操场、教学设施和生活配套分阶段建设。校史照片可以把踏勘、奠基、场馆施工和后来的校园远景串起来，辨别各阶段中的不同建设内容。

校区投入使用后，学校形成南湖与浑南等地点协同的办学格局。图书馆、教学楼与体育场所分别承担学习、研究和生活服务。要了解初期有哪些院系或设施先行开放，应查建设报道与具体入驻记录。秋季图书馆外景等当代摄影记录今天的校园，不能用于标注校区开工或启用日期。','hunnan','hunnan-foundation' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='hunnan' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'hunnan' FROM content WHERE slug='hunnan' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='hunnan');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'组织沿革与校园位置','东北大学秦皇岛分校位于河北秦皇岛，前身为 1987 年设立的东北工学院秦皇岛分院。1993 年随学校恢复东北大学校名，分院改称东北大学秦皇岛分校。1998 年随东北大学划归教育部直属。三次变化分别对应新设分院、名称调整和主管关系变动。

分校随着校园建设拓展教学、科研与生活空间，逐步形成工科与其他学科共同发展的办学布局。分校简介、校园照片和基建管理处的示意图承担不同功能。简介可核对组织沿革，实景可辨认现场，示意图便于定位主要空间。后两类属于较新的材料，不能作为 1987 年办学起点的历史照片。','neuq-intro8',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='qinhuangdao' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'neuq-intro8' FROM content WHERE slug='qinhuangdao' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='neuq-intro8');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'展品题文与原校址的关系','西安分校校舍奠基石与 1936 年西安办学点的校舍建设有关。校方在迁徙历史专题中介绍了张学良题写的碑文，并明确把校史馆展出的实体标为仿制件。碑文叙述了学校离开沈阳以后在外继续办学的处境，和年表记录分校建设的日期能够相互补充。

展品页将其作为带有题文的文献性实物来读。仿制件记录的是博物馆如何保存和呈现碑文，其材料、尺寸和布展位置不能自动等同原石。当时西安分校的校门照片用来说明校舍实景，碑面题文用于确认对建校经历的表述。辨认原件、仿制件与影像资料，是理解这件展品的前提。','move','xian-gate' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='xian-replica' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='xian-replica' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'实物、陈列与参赛档案','手提箱与刘长春 1932 年赴洛杉矶的经历相联系。参赛之前的国内训练、出发、航程和抵达后的预赛，需要分别通过奥运史与学校体育资料确认。手提箱提供的是随身物件线索。展厅中的陈列照允许观察箱体外观及博物馆展示方式，不能仅从照片判断箱子的制造时间或旅途中装载的物品。

本馆原图来源是维基共享资源中单独著录的馆藏陈列照片。它与开幕式中国代表队入场照分属不同对象和用途。读展品时可以先看实物陈列，再进入刘长春人物页及赛事条目，沿着训练与参赛的文献补齐背景。','archive-suitcase',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='olympic-case' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'archive-suitcase' FROM content WHERE slug='olympic-case' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='archive-suitcase');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'表格的年代、内容及阅读方法','院系设置表关联 1950 年东北工学院合组后的教学组织。校方的南湖建校专题同时保存院校形成图和此表。形成图标示办学力量从何处汇入，设置表显示这些资源如何组织成不同院系及专业。阅读时可先确认年份，再按栏目对照当时的教学门类。

学校此后逐步迁入南湖，并继续调整学科安排。不能用后来的学院名称去替换 1950 年表中的原称，也不能把表中所有条目理解成当年新成立的单位。它适合与校舍照片及学科沿革对照，借此考察矿业、冶金、机电等方向在工业教育中的分工。','nanhu','nit-lineage' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='nit-table' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'nanhu' FROM content WHERE slug='nit-table' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='nanhu');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'刊物的版本、出版组织与使用边界','《国立东北大学校刊》第九卷留下了学校刊物体系中的一份材料。数字化文件保存封面、出版标记及原页编排，使读者可以查看版本和学校的出版组织。校刊上的学校通知、纪要及文字报道，要以对应卷次、期号和页码作为查证依据。仅有一张首页图只足以辨认这一份扫描对象。

学校在不同办学阶段使用过不同刊名和编辑组织。本页标明馆藏文件的原题名与卷次。张学良题词是另一份与学校出版活动相关的材料，可以作为独立档案查阅，不代表题词必然印在本馆展示的这一卷。','journal',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='weekly' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'journal' FROM content WHERE slug='weekly' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='journal');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'样品对应的工艺和可核查信息','样品照片出自东北大学轧制技术研究专题，原报道把它标为超级钢样品。钢材的强度、塑性及其他使用性能，要通过材料成分、轧制工艺、冷却制度和测试条件解释。样品的外观可以说明制备结果作为实体存在，无法以肉眼直接读出材料内部组织或力学数据。

实验室照片显示控制冷却研究的环节。样品的制造条件与推向生产线的验证仍需查看技术记录、试验结果和合作材料。本页以样品辨认研究对象，工业生产及其应用沿革可在“超级钢进入工业生产”条目继续阅读。','roll','wang-cooling' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='steel-specimen' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'roll' FROM content WHERE slug='steel-specimen' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='roll');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'轧制、连轧自动化与科研平台','轧制利用轧辊使钢坯发生塑性变形，既改变尺寸和形状，也在温度、变形与冷却的共同作用下影响材料组织。连续轧制的多个机架前后相接，钢材的运动、温度和厚度变化彼此影响。自动控制需要将设备运行状态和材料参数用传感信号记录，依据模型及反馈调整工艺。

东北大学的这方面研究以早期轧钢实验室为基础，逐步发展到轧制技术及连轧自动化国家重点实验室。研究涉及钢材制备、工艺测量和生产线自动化，实验装置用于验证机制，在企业现场还要检查连续运行、设备协同及工艺一致性。实验室影像和试制材料可用于认识研究环节，具体工业应用应追踪到合作项目。','roll',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='rolling' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'roll' FROM content WHERE slug='rolling' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='roll');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'学科形成、控制对象与研究平台','东北大学的工业自动化研究以工业电气化专业建设为历史基础。早期教学关心电机、供电及设备如何参与生产，工厂对连续稳定运行的需求促使课程和研究进一步讨论反馈与调节。随着计算机技术进入工业现场，研究逐步涉及利用模型、程序和测量数据控制多设备及连续过程。

冶炼、选矿等流程工业中，原料状态与设备条件变化会影响多个指标。工业自动化研究通常包括获取过程数据、建立控制模型、采取调节措施和验证运行结果。教学及工程应用的历史由专业沿革、研究团队及具体课题共同说明。办公室人物照和师生讨论照属于人才和学科传承的材料。','control-hall',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='industrial-control' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'control-hall' FROM content WHERE slug='industrial-control' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='control-hall');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'铝电解的生产问题与科研方向','工业制铝需要在高温熔盐体系中进行电解。氧化铝在电解质中溶解，外加电流推动金属铝生成。设备连续运行时，电流、槽温、电解质组成及电极状态会共同影响用电量、槽内稳定性和铝的质量。降低运行温度与改善电极，都需要与生产效率和操作可靠性一起考察。

邱竹贤先在企业从事生产与培训，后在东北工学院开展铝电解教学及研究。校方回顾记载其研究包含槽内节能、熔盐物理化学和界面问题，并形成相关教材与工业试验。人物页讲述他的生平，本条目从工艺和学科的角度解释这些课题为什么会在冶金教育中出现。','qiu',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='aluminum' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'qiu' FROM content WHERE slug='aluminum' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='qiu');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'创校、校舍和专业建设','1921 年，奉天方面提出联合设立大学的议案，1922 年成立筹备委员会。东北大学于 1923 年正式成立，文法和理工教学最初使用两处既有校舍。北陵新址逐步建成后，一部分教学和校务由早期场地集中到北陵。校印、奠基照及校门影像记录了不同建设节点。

1920 年代后期，学校增设专业、聘请教师并发展体育活动。建筑学系的设立、首批女学生录取和校办工厂等材料各自说明办学规模扩展的方式。1931 年九一八事变结束了学校在此阶段相对稳定的沈阳办学，随后的迁徙另列入战时阶段。','early',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='origin-era' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'early' FROM content WHERE slug='origin-era' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='early');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'北平、关中、开封与四川三台','1931 年之后，东北大学离开沈阳原校舍，在北平恢复部分教学。战事及校务条件继续变化，西安分校、开封办事处及三台校址先后在办学中发挥作用。分校与学院并非始终沿同一线路行动，工学院后来参与国立西北工学院的组建。

1938 年起，学校在三台利用地方既有建筑继续教学、培养学生与展开研究。金毓黻等学者所从事的东北史地经济研究，使故乡文献在迁徙中仍被整理。抗战结束后师生分批返沈，校舍修复和教学恢复继续进行。迁校路线、院系去向与校区照片需要分阶段对照。','move',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='war-era' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='war-era' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'工学院阶段的教学组织与科研方向','1949 年，返回东北的部分办学力量参与组建沈阳工学院。1950 年沈阳工学院、抚顺矿业专科学校和鞍山工业专科学校合组东北工学院。学校在长沼湖畔建设南湖校区，用建筑、冶金、采矿和机电等学馆承载专业课程、实习和实验。

这一时期中，工科院系与厂矿合作，教学涵盖工艺、设备运行及控制。计算机样机、工业自动化专业和有色冶金研究体现出学科在工业需求中的发展。1960 年学校列入全国重点大学，1987 年设立秦皇岛分院。办学规模、科研和地域布局由此出现进一步变化。','nanhu',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='industry-era' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'nanhu' FROM content WHERE slug='industry-era' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='nanhu');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'复名、院校组织与新校区','1993 年东北工学院恢复东北大学校名，秦皇岛分院也随之更名。1997 年沈阳黄金学院并入，1998 年学校划转为教育部直属。复名、合并与主管关系调整分别有各自的行政记录，体现出 1990 年代学校组织的几次变化。

学校随后拓展校园建设与学科工作，浑南校区于 2014 年开始投入使用，学校于 2017 年进入首轮一流大学建设高校行列。2023 年举行建校百年庆祝大会。从复名文件、建设照片到大会影像，可以依次观察校名、空间和办学发展阶段。','charter',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='new-era' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'charter' FROM content WHERE slug='new-era' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='charter');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'早期办学的制度和空间','这个展厅涵盖 1921 年至 1930 年的筹备与发展。创建过程包含地方议案、筹备机构、正式设校和分科开课，北陵校舍建设随后使校园形成相对完整的教学空间。1925 年北陵校门影像是一件可辨认地点与阶段的材料。

参观时可把条目分成学校创设、校舍建设和专业课程三条线。校印与典礼材料分别显示行政身份和开学活动，工厂外景反映机械教育进入生产现场。建筑学教师的测绘与女性学生的校园活动，则说明大学扩展以后在课程与学生生活中出现的变化。','early','beiling-gate-1925' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='first-light' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'early' FROM content WHERE slug='first-light' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='early');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'迁徙时期的办学组织','这个展厅从 1931 年九一八事变后离开沈阳讲到抗战胜利后返校。北平、开封、西安、三台承担不同阶段的教学和校务，各学院并不总在同一地点。北平学生夜读、河南大学办事处合影和西安分校校门能对应当时的具体场景。

三台是较长期的办学点，学校利用现有建筑继续教学和研究。返沈修缮影像属于战后的恢复阶段。阅读展厅材料时，可以用校门、办事处及师生合影识别办学空间，再循年表核对各项活动发生的时间。','move','xian-gate' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='on-the-road' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'move' FROM content WHERE slug='on-the-road' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='move');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'人物在校史中的具体工作','学校早期人物的经历涉及创办、院系建设、教学及体育活动。王永江与早期校务和校训相联系，张学良与校务和体育支持相联系，梁思成与林徽因参与建筑教育。1929 年校徽影像提供林徽因参与校园设计的具体材料，建筑测绘照片则对应两位教师的专业实践。

校史人物的贡献还延伸到迁徙中的教育组织、工科办学和现代科研。个人档案中的肖像可以识别人，教学、科研和比赛材料用来检验明确的活动。与学校有关的职务、校外经历和后期纪念属于不同传记线索，本展厅沿这些线索连接人物与事件。','symbols','emblem-1929' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='people-stories' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'symbols' FROM content WHERE slug='people-stories' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='symbols');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'工科院校的形成和专业分工','这一展厅从 1949 年沈阳工学院与 1950 年东北工学院的形成讲起。学校将不同院校的工矿教育资源汇合，在南湖营建学馆，并开展适应工业建设的专业教育。院系设置表可以辨认成立早期的学科架构，建筑照片可以进一步说明专业与校园空间的联系。

教育的内容还通过工厂现场进入学校。冶金、机电及自动化教师同企业合作，学生在课程、工艺实习和工程设计中接触真实问题。教材稿本、课堂照片和合作材料提供不同层次的证据，可用来了解专业培养如何随工业技术变化。','nanhu','nit-departments' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='industry-stories' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'nanhu' FROM content WHERE slug='industry-stories' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='nanhu');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'研究平台、技术验证和人才培养','科研展厅包括工艺研究、设备控制和交叉学科培养。轧制与连轧自动化的工作连接钢铁材料、设备和工业生产；流程工业控制则关心运行状态、工艺模型及长期稳定性。照片中可见的实验环节需要与课题材料及试验条件相互参照。

未来技术学院属于科研和教育进一步交叉的阶段。教育部门的名单与批复可核对建设节点，校方活动记录可以认识课程、实践课题和联合培养。展厅将这些新方向与早期实验室组织结合阅读，各处的结果仍以具体项目为准。','roll',NULL FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='research-stories' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'roll' FROM content WHERE slug='research-stories' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='roll');
INSERT INTO story_section(content_id,ordinal_no,heading,body,source_id,media_id) SELECT c.id,COALESCE(MAX(s.ordinal_no),0)+1,'校园空间、纪念活动与百年节点','学校的校园从早期北陵、迁徙办学地点，发展到南湖、浑南和秦皇岛等办学空间。相同校园也会随教学、生活和公共活动需要增加建筑与设备。老校门、学馆和新校区照片分别提供建筑沿革的线索。

2023 年的百年庆祝大会在南湖校区刘长春体育馆举行。会场照片对应具体日期和场所，在校园纪念史中与校史馆揭牌、校庆文艺活动等资料并列。游览这间展厅时，可以把某处建筑的平日用途与它在某次校史事件中承担的角色分开了解。','centennial8','centennial-hall8' FROM content c LEFT JOIN story_section s ON s.content_id=c.id WHERE c.slug='campus-stories' GROUP BY c.id;
INSERT INTO content_source(content_id,source_id) SELECT id,'centennial8' FROM content WHERE slug='campus-stories' AND NOT EXISTS (SELECT 1 FROM content_source WHERE content_id=content.id AND source_id='centennial8');
INSERT INTO relation(from_id,to_id,label,source_id) SELECT p.id,c.id,'对应档案',m.source_id FROM content p JOIN media m ON p.media_id=m.id CROSS JOIN content c WHERE p.slug='image-centennial-hall8' AND c.slug='campus-stories';
INSERT INTO relation(from_id,to_id,label,source_id) SELECT p.id,c.id,'对应档案',m.source_id FROM content p JOIN media m ON p.media_id=m.id CROSS JOIN content c WHERE p.slug='image-centennial-hall8' AND c.slug='centenary';
INSERT INTO relation(from_id,to_id,label,source_id) SELECT p.id,c.id,'对应档案',m.source_id FROM content p JOIN media m ON p.media_id=m.id CROSS JOIN content c WHERE p.slug='image-chai-centennial8' AND c.slug='chai-tiayou';
INSERT INTO relation(from_id,to_id,label,source_id) SELECT p.id,c.id,'对应档案',m.source_id FROM content p JOIN media m ON p.media_id=m.id CROSS JOIN content c WHERE p.slug='image-software-group8' AND c.slug='liu-jiren';
INSERT INTO relation(from_id,to_id,label,source_id) SELECT p.id,c.id,'对应档案',m.source_id FROM content p JOIN media m ON p.media_id=m.id CROSS JOIN content c WHERE p.slug='image-software-group8' AND c.slug='neusoft-start';
INSERT INTO relation(from_id,to_id,label,source_id) SELECT p.id,c.id,'对应档案',m.source_id FROM content p JOIN media m ON p.media_id=m.id CROSS JOIN content c WHERE p.slug='image-university-science-park8' AND c.slug='neusoft-start';
