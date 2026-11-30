ALTER TABLE member ADD COLUMN enabled BOOLEAN NOT NULL DEFAULT TRUE;
CREATE TABLE story_section (
  content_id BIGINT NOT NULL,
  ordinal_no INTEGER NOT NULL,
  heading VARCHAR(150) NOT NULL,
  body TEXT NOT NULL,
  source_id VARCHAR(140) NOT NULL,
  media_id VARCHAR(100),
  PRIMARY KEY(content_id,ordinal_no),
  FOREIGN KEY(content_id) REFERENCES content(id) ON DELETE CASCADE,
  FOREIGN KEY(source_id) REFERENCES historical_source(id),
  FOREIGN KEY(media_id) REFERENCES media(id)
);
CREATE TABLE campus_photo (
  content_id BIGINT PRIMARY KEY,
  campus VARCHAR(20) NOT NULL,
  season VARCHAR(20) NOT NULL,
  FOREIGN KEY(content_id) REFERENCES content(id) ON DELETE CASCADE,
  CHECK(campus IN ('nanhu','hunnan','unknown')),
  CHECK(season IN ('spring','summer','autumn','winter','unknown'))
);
CREATE INDEX ix_campus_filter ON campus_photo(campus,season);
CREATE TABLE visitor_album (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  member_id BIGINT NOT NULL,
  title VARCHAR(64) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(member_id) REFERENCES member(id),
  UNIQUE(member_id,title), UNIQUE(id,member_id)
);
CREATE TABLE album_item (
  album_id BIGINT NOT NULL,
  member_id BIGINT NOT NULL,
  content_id BIGINT NOT NULL,
  PRIMARY KEY(album_id,content_id),
  FOREIGN KEY(album_id,member_id) REFERENCES visitor_album(id,member_id) ON DELETE CASCADE,
  FOREIGN KEY(member_id,content_id) REFERENCES favorite(member_id,content_id) ON DELETE CASCADE
);
CREATE TABLE visitor_history (
  member_id BIGINT NOT NULL,
  content_id BIGINT NOT NULL,
  viewed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY(member_id,content_id),
  FOREIGN KEY(member_id) REFERENCES member(id),
  FOREIGN KEY(content_id) REFERENCES content(id) ON DELETE CASCADE
);
CREATE INDEX ix_history_recent ON visitor_history(member_id,viewed_at);
