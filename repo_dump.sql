BEGIN TRANSACTION;
CREATE TABLE items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        received_at TEXT NOT NULL,
        sender_id TEXT,
        original_filename TEXT,
        saved_path TEXT NOT NULL,
        mime TEXT,
        sha256 TEXT,
        category TEXT,
        date_value TEXT,
        source TEXT,
        caption TEXT,
        ocr_text TEXT,
        fields TEXT,            -- JSON blob for extra/xyz columns
        needs_review INTEGER DEFAULT 0
    );
INSERT INTO "items" VALUES(2,'2026-08-22T19:36:44.093177Z','8756317572','legal_pad_notes.jpg','/opt/hermes/repo/images/2026-08/20260822_193644_72ee1f6df6d1493e.jpg',NULL,'72ee1f6df6d1493e',NULL,NULL,'telegram','The Legal Pad - handwritten study notes, TOVA attention test scores, dates, pink sticky notes','a

—_||_=2 _

Dake ono.rd wonsl
& > Chee
PA 2 abe Oe Dour

Ontvic 4 wx wntcdant |

ORE Um Sue. &
t
So Se ba conchae §

| eau Ee
Open > nw 9  eiges

 [DEER (LasF ia

loud > insteauss on?

Vineland
40- 10 -aw
bedor ies =
us 70     re]
       y
Ae Anat tone
Sf Dade swell

ss           rm phen
i ae eee mentor FES
85 promenanc, rnantion 4
og[14(20 ¢ SUED vepoers
2 ACL
201
> Pliers - HAEHS','{"subject": "study notes", "type": "handwritten notebook", "contains": "TOVA attention test, dates, sticky notes", "vision_text": "The Legal Pad - handwritten study notes. Includes TOVA attention test scores (08/13/20 - 1 Visual, 2 Auditory), dates, assessment notes, and pink sticky notes. Handwriting is not OCR-readable; this vision transcription is the searchable content."}',0);
DELETE FROM "sqlite_sequence";
INSERT INTO "sqlite_sequence" VALUES('items',4);
COMMIT;
