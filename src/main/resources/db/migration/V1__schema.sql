CREATE TABLE historical_source (
  id VARCHAR(140) PRIMARY KEY, title VARCHAR(240) NOT NULL,
  organization VARCHAR(180) NOT NULL, url VARCHAR(800) NOT NULL,
  publication_date VARCHAR(24) NOT NULL, accessed_on VARCHAR(24) NOT NULL, note VARCHAR(900) NOT NULL
);
CREATE TABLE media (
  id VARCHAR(100) PRIMARY KEY, title VARCHAR(220) NOT NULL, category VARCHAR(40) NOT NULL,
  filename VARCHAR(110) NOT NULL, thumbnail VARCHAR(110) NOT NULL, display_year INTEGER,
  credit VARCHAR(240) NOT NULL, license_label VARCHAR(180) NOT NULL,
  width_px INTEGER NOT NULL, height_px INTEGER NOT NULL,
  source_id VARCHAR(140) NOT NULL, CONSTRAINT fk_media_source FOREIGN KEY(source_id) REFERENCES historical_source(id)
);
CREATE TABLE content (
  id BIGINT AUTO_INCREMENT PRIMARY KEY, slug VARCHAR(110) NOT NULL UNIQUE,
  kind VARCHAR(20) NOT NULL, title VARCHAR(220) NOT NULL, category VARCHAR(80) NOT NULL,
  sort_year INTEGER, date_label VARCHAR(80) NOT NULL, body TEXT NOT NULL,
  media_id VARCHAR(100), published BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT fk_content_media FOREIGN KEY(media_id) REFERENCES media(id)
);
CREATE INDEX ix_content_browse ON content(kind,published,sort_year,id);
CREATE TABLE content_source (
  content_id BIGINT NOT NULL, source_id VARCHAR(140) NOT NULL,
  PRIMARY KEY(content_id,source_id),
  FOREIGN KEY(content_id) REFERENCES content(id) ON DELETE CASCADE,
  FOREIGN KEY(source_id) REFERENCES historical_source(id)
);
CREATE TABLE relation (
  id BIGINT AUTO_INCREMENT PRIMARY KEY, from_id BIGINT NOT NULL, to_id BIGINT NOT NULL,
  label VARCHAR(120) NOT NULL, source_id VARCHAR(140) NOT NULL,
  FOREIGN KEY(from_id) REFERENCES content(id),
  FOREIGN KEY(to_id) REFERENCES content(id),
  FOREIGN KEY(source_id) REFERENCES historical_source(id),
  CONSTRAINT uq_relation UNIQUE(from_id,to_id,label),
  CONSTRAINT chk_edge CHECK(from_id <> to_id)
);
CREATE INDEX ix_relation_to ON relation(to_id);
CREATE TABLE hall_section (
  hall_id BIGINT NOT NULL, ordinal_no INTEGER NOT NULL, item_id BIGINT NOT NULL,
  PRIMARY KEY(hall_id,ordinal_no), UNIQUE(hall_id,item_id),
  FOREIGN KEY(hall_id) REFERENCES content(id) ON DELETE CASCADE,
  FOREIGN KEY(item_id) REFERENCES content(id)
);
CREATE TABLE member (
  id BIGINT AUTO_INCREMENT PRIMARY KEY, username VARCHAR(32) NOT NULL UNIQUE,
  password_hash VARCHAR(100) NOT NULL, nickname VARCHAR(50) NOT NULL,
  role_name VARCHAR(12) NOT NULL, created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE favorite (
  member_id BIGINT NOT NULL, content_id BIGINT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY(member_id,content_id),
  FOREIGN KEY(member_id) REFERENCES member(id), FOREIGN KEY(content_id) REFERENCES content(id)
);
CREATE INDEX ix_favorite_content ON favorite(content_id);
CREATE TABLE remark (
  id BIGINT AUTO_INCREMENT PRIMARY KEY, member_id BIGINT NOT NULL, content_id BIGINT NOT NULL,
  body VARCHAR(600) NOT NULL, moderation VARCHAR(12) NOT NULL DEFAULT 'PENDING',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(member_id) REFERENCES member(id), FOREIGN KEY(content_id) REFERENCES content(id),
  CONSTRAINT chk_moderation CHECK(moderation IN ('PENDING','APPROVED','REJECTED'))
);
CREATE INDEX ix_remark_public ON remark(content_id,moderation,created_at);
CREATE INDEX ix_remark_members ON remark(member_id,created_at);
