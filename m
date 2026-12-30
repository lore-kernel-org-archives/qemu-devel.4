Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D36606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzG5L41w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVd-0001BX-Ia; Wed, 30 Dec 2026 01:50:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVb-00018e-Oe
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:03 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVS-0006yw-EZ
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:00 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f59c999af7so47751195ad.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613389; x=1799218189; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YQZXKUfmHsI9mwzflRhnUHgsW+p1cYxg/loIX6NFS0o=;
 b=pzG5L41wVfmVfhbLI1VpYl3gOlUJiSYIHG5mPZAZIwloZ9ynA3IjP4Q+cFwbXgrcfo
 skviszL+mtGOG2uS6SR1vr2wUh8k7RNL8VoZz2yUYS6VQjaoigBZPBiTC8tKZg0lALtK
 BqU47GVZMhsZT/9LTRKcYcGz8UacN+3f9rUls7KD4tsJZjGX2KQ3NT0OYKCeldPn/FtT
 XZN/8LsJ042DPNMzz7HWy8Ici0yDKxRnsK4tS8tOakGmT2XXBCu2Rjvsb7N94aviF78F
 idIyyaHOAIBZa3JcCc3rsJq5F2ESV50y+kXhI4oRXm4PqlfuBLmXa4pe09KX8N2znzAO
 RH7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613389; x=1799218189;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YQZXKUfmHsI9mwzflRhnUHgsW+p1cYxg/loIX6NFS0o=;
 b=tx11e+DmwS/cweWa4rSfU3TSueTbsNYOM3RrU5W8W3SEW8jhfJurJ7cGfWvrZKr1yC
 9QU1CPaiaGdlUQsrt1im8BiGYAlYQY4q2OxJQzEKJiGis5UnHGATz9P6vvFFdtHk7ab+
 9SQ7qADnjtkGwlwS2CLm9MCQUFdTG3d+Uo/tq6VkUtD23aCC2aanTobYk+Bp745KAcSB
 /Mj+zolc/9fkXyokyMJQikIY0Wd7ea0WTHYH5FKtLEPzVDVqEY8FlgMoqb0MzfFqEII8
 TvudzoiDLqZ9pfs8SdE7TbgO0i8fFMI6FLaah864XdY+ZzRRdsnUc2528b+q1fR2yYI+
 NX+g==
X-Gm-Message-State: AB4q+uE5OGA5mLac1etfBZ0fTyXR3Zld2H/RFJPKaO0ltYhjq2dotAga
 FfKma0E+bbXcwHo61um5+5aIEwdHjzsi9WxztA8Ysg2tZPsIDL6FnddX0PzI96bTWEw=
X-Gm-Gg: AZFdTZc7b8IZF4jGxqqzRYdS5fjGvGoE8m4haBTINWnioA7Y93HgAAz0kXrtv6AQgvN
 CrpIXrGZLsHSX/uu+qJ0vEG8YWxKKQQTn5azZ5/JFU84Uf/qUGbk3wgmiaihYExfgS0CCsH+urM
 9MewbkXJ/WrsGvfwcVZxqko+4Ih10tgxjM3/KhyQZjesdXMc//YVpeGYdGTMciNqKgOtk3xFNrF
 0rHTImOxWPiLO4xbDNx6bosguJj9T4mjOCElhdvtB5U+OfX17oOUFgn53G+0upgECIKBfK+lyo8
 DO8Bcb3PWSiZtEs/FJ59Kn6+hJe1xUWaTXL0MEfbMb4PZf8vte4R/dNN0yWlTRcysDjor54xy26
 c+dTFdBtt49d41+a5OgSZkFdyKviUMEye1RR08zYpQRrud+fvjj7B1odrsdG/knDES/wnk1oHeX
 aZUQOkq6c9i/h8zNbkhTjAvAPYsSJuJV/9LiVTymxJt18odergDQErYO2oHc1xPBNhFPYJNiRRc
 XkoxQRs7LERP0HZSQIHT/Rue2NS2dpSsbYc4s6ksJCQ+v8FkpadksyQV/EGLwPvSKgdG4SoRYqx
 qaY6GtZ417179C3f00SWM4e6qM65nZA7vRLJnK2J0LrzV0IYzhyc+oSXyq6R77cV6D5gg8Jvg/L
 JXIvkL6Ua
X-Received: by 2002:a17:902:f708:b0:2f0:7e65:bf0b with SMTP id
 d9443c01a7336-2f7722fe812mr217781215ad.24.1798613388754; 
 Tue, 29 Dec 2026 22:49:48 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.49.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:49:48 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 04/17] hw/scsi/scsi-tape: implement fixed-block READ(6) and
 record joining
Date: Wed, 30 Dec 2026 12:17:41 +0530
Message-ID: <264914269eda4b20e2cee042b32bbc2cfa9a3084.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x62c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Craig Lalley <mr_lalley@yahoo.com>

Add fixed-mode READ(6) support with a 16 MiB total transfer limit,
2 MiB per-record length validation, deferred CHECK CONDITION reporting
on mid-transfer filemarks/EOD/ILI/errors, and the join-records property
for cutting fixed blocks across record boundaries.

Synchronize intra-record reads to a record boundary before starting a
variable-mode READ(6).

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c | 178 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 177 insertions(+), 1 deletion(-)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 223a8fa1ad..25b33e76cd 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -43,6 +43,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(SCSITapeState, SCSI_TAPE)
 #define SCSI_TAPE_MIN_BUFLEN            256
 /* Largest record advertised by READ BLOCK LIMITS and variable transfers. */
 #define SCSI_TAPE_MAX_BLOCK_LEN         (2 * MiB)
+/* Largest total transfer accepted for a fixed-mode READ(6)/WRITE(6). */
+#define SCSI_TAPE_MAX_FIXED_XFER        (16 * MiB)
 /* Largest transfer accepted for non-media commands. */
 #define SCSI_TAPE_MAX_OTHER_XFER        (64 * KiB)
 
@@ -70,10 +72,20 @@ struct SCSITapeState {
     /* Byte offset in the image of the next record header; 0 is BOP. */
     uint64_t pos;
 
+    /*
+     * Bytes of the record at @pos already returned by fixed-mode READ(6).
+     * With "join-records", fixed-mode blocks need not line up with
+     * records, so a read may stop in the middle of a record; 0 means "on
+     * a record boundary".
+     */
+    uint32_t rec_consumed;
+
     /* Block length used for fixed-mode transfers ("block-size"). */
     uint32_t block_size;
     /* Report EOM at every end of data ("eom-at-eod"). */
     bool eom_at_eod;
+    /* Fixed-mode reads cut blocks across records ("join-records"). */
+    bool join_records;
 
     /* Exact host-file byte length for raw and qcow2-over-file backends. */
     bool has_exact_len;
@@ -213,6 +225,25 @@ static void scsi_tape_skip_gap(SCSITapeState *s)
     s->pos += 4;
 }
 
+/*
+ * Commands that count whole records (SPACE, variable-mode READ) cannot
+ * start in the middle of a record.  If a fixed-mode READ with
+ * "join-records" stopped inside one, the part already returned counts
+ * as read and the record is passed.
+ */
+static void scsi_tape_sync_to_record_boundary(SCSITapeState *s)
+{
+    uint32_t len = 0;
+
+    if (s->rec_consumed == 0) {
+        return;
+    }
+    s->rec_consumed = 0;
+    if (scsi_tape_peek_record(s, &len) == TAP_REC_DATA) {
+        scsi_tape_skip_data(s, len);
+    }
+}
+
 /* Sense data */
 
 static const SCSISense scsi_tape_sense_filemark = {
@@ -265,8 +296,133 @@ static void scsi_tape_defer_check_condition_info(SCSITapeReq *r,
     r->deferred_check = true;
 }
 
+static void scsi_tape_defer_check_condition(SCSITapeReq *r, SCSISense sense)
+{
+    scsi_req_build_sense(&r->req, sense);
+    r->deferred_check = true;
+}
+
 /* Commands */
 
+/*
+ * Fixed-mode READ(6): @want bytes is the requested number of blocks times
+ * the block length.  Each record is one block.  A record of any other
+ * length is an incorrect-length block (SCSI-2 10.2.4): the read stops
+ * after it with ILI, none of its data is returned, and INFORMATION
+ * counts the blocks not read, that one included.
+ *
+ * With "join-records" the blocks are instead cut from the record stream
+ * irrespective of record boundaries, so one record may feed several
+ * blocks (and several commands) and one block may span several records.
+ */
+static int scsi_tape_read6_fixed(SCSITapeReq *r, uint32_t want)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    uint32_t blocks_req = want / s->block_size;
+    uint32_t got = 0;
+    bool stopped = false;
+    bool has_info = true;
+    SCSISense sense = SENSE_CODE(NO_SENSE);
+    uint8_t bits = 0;
+
+    while (got < want && !stopped) {
+        uint32_t len = 0;
+        uint32_t avail, n;
+
+        switch (scsi_tape_peek_record(s, &len)) {
+        case TAP_REC_DATA:
+            if (len > SCSI_TAPE_MAX_BLOCK_LEN) {
+                sense = SENSE_CODE(READ_ERROR);
+                has_info = false;
+                stopped = true;
+                break;
+            }
+            if (!s->join_records && len != s->block_size) {
+                scsi_tape_skip_data(s, len);
+                bits = SENSE_ILI;
+                stopped = true;
+                break;
+            }
+            if (s->rec_consumed >= len) {
+                /* Fully consumed (or empty) record: move on. */
+                scsi_tape_skip_data(s, len);
+                s->rec_consumed = 0;
+                break;
+            }
+            avail = len - s->rec_consumed;
+            n = MIN(avail, want - got);
+            if (blk_pread(s->qdev.conf.blk, s->pos + 4 + s->rec_consumed,
+                          n, r->buf + got, 0) < 0) {
+                sense = SENSE_CODE(IO_ERROR);
+                has_info = false;
+                stopped = true;
+                break;
+            }
+            got += n;
+            if (n == avail) {
+                scsi_tape_skip_data(s, len);
+                s->rec_consumed = 0;
+            } else {
+                s->rec_consumed += n;
+            }
+            break;
+        case TAP_REC_ERASE_GAP:
+            scsi_tape_skip_gap(s);
+            break;
+        case TAP_REC_FILEMARK:
+            /* Stop after the filemark; the records behind it stay. */
+            scsi_tape_skip_filemark(s);
+            sense = scsi_tape_sense_filemark;
+            bits = SENSE_FILEMARK;
+            stopped = true;
+            break;
+        case TAP_REC_END_MEDIUM:
+            sense = scsi_tape_sense_eod;
+            bits = scsi_tape_eod_bits(s);
+            stopped = true;
+            break;
+        case TAP_REC_IOERR:
+            sense = SENSE_CODE(IO_ERROR);
+            has_info = false;
+            stopped = true;
+            break;
+        }
+    }
+
+    r->buflen = got;
+    if (stopped) {
+        /*
+         * INFORMATION is the number of blocks not read.  An
+         * incorrect-length record, or with "join-records" a trailing
+         * partial block, is not counted as read and is flagged with ILI.
+         */
+        uint32_t information = blocks_req - got / s->block_size;
+        bool ili = (bits & SENSE_ILI) || (got % s->block_size) != 0;
+
+        trace_scsi_tape_read6(s->qdev.id, r->req.lun, r->req.tag, 1, 0,
+                              want, got, ili, information);
+        if (got == 0) {
+            if (has_info) {
+                scsi_tape_check_condition_info(r, sense, bits, information);
+            } else {
+                scsi_tape_check_condition(r, sense);
+            }
+            return 0;
+        }
+        if (!has_info) {
+            scsi_tape_defer_check_condition(r, sense);
+        } else {
+            scsi_tape_defer_check_condition_info(r, sense,
+                                                 bits | (ili ? SENSE_ILI : 0),
+                                                 information);
+        }
+        return got;
+    }
+    trace_scsi_tape_read6(s->qdev.id, r->req.lun, r->req.tag, 1, 0,
+                          want, got, 0, 0);
+    return got;
+}
+
 /* Variable-mode READ(6): one record per command. */
 static int scsi_tape_read6_variable(SCSITapeReq *r, uint32_t xfer, bool sili)
 {
@@ -277,6 +433,8 @@ static int scsi_tape_read6_variable(SCSITapeReq *r, uint32_t xfer, bool sili)
     bool over, under, ili = false;
     int32_t information = 0;
 
+    scsi_tape_sync_to_record_boundary(s);
+
     /* Erase gaps are neither data blocks nor tape marks (SCSI-2 10.1.4). */
     while ((kind = scsi_tape_peek_record(s, &len)) == TAP_REC_ERASE_GAP) {
         scsi_tape_skip_gap(s);
@@ -339,13 +497,23 @@ static int scsi_tape_read6_variable(SCSITapeReq *r, uint32_t xfer, bool sili)
     return n;
 }
 
+/*
+ * A fixed-block transfer of one or more blocks while no block length is
+ * set (variable-block mode) has no defined size.
+ */
+static bool scsi_tape_fixed_without_length(SCSITapeState *s, uint8_t *cdb)
+{
+    return s->block_size == 0 && (ldl_be_p(&cdb[1]) & 0xffffff) != 0;
+}
+
 static int scsi_tape_read6(SCSITapeReq *r, uint8_t *cdb)
 {
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
     bool fixed = cdb[1] & 0x01;
     bool sili = cdb[1] & 0x02;
     uint32_t xfer = r->req.cmd.xfer;
 
-    if (fixed) {
+    if (fixed && (sili || scsi_tape_fixed_without_length(s, cdb))) {
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
         return 0;
     }
@@ -353,6 +521,9 @@ static int scsi_tape_read6(SCSITapeReq *r, uint8_t *cdb)
         /* Not an error; nothing is transferred and the tape does not move */
         return 0;
     }
+    if (fixed) {
+        return scsi_tape_read6_fixed(r, xfer);
+    }
     return scsi_tape_read6_variable(r, xfer, sili);
 }
 
@@ -405,6 +576,9 @@ static bool scsi_tape_xfer_refused(const SCSIRequest *req, const uint8_t *buf)
 {
     switch (buf[0]) {
     case READ_6:
+        if (buf[1] & 0x01) {
+            return req->cmd.xfer > SCSI_TAPE_MAX_FIXED_XFER;
+        }
         return req->cmd.xfer > SCSI_TAPE_MAX_BLOCK_LEN;
     default:
         return req->cmd.xfer > SCSI_TAPE_MAX_OTHER_XFER;
@@ -558,6 +732,7 @@ static void scsi_tape_realize(SCSIDevice *dev, Error **errp)
     s->qdev.type = TYPE_TAPE;
     s->qdev.blocksize = s->block_size;
     s->pos = 0;
+    s->rec_consumed = 0;
     s->loaded = blk_is_inserted(s->qdev.conf.blk);
     if (s->loaded) {
         scsi_tape_refresh_exact_length(s);
@@ -572,6 +747,7 @@ static const Property scsi_tape_properties[] = {
     DEFINE_PROP_STRING("product", SCSITapeState, product),
     DEFINE_PROP_STRING("ver", SCSITapeState, ver),
     DEFINE_PROP_BOOL("eom-at-eod", SCSITapeState, eom_at_eod, false),
+    DEFINE_PROP_BOOL("join-records", SCSITapeState, join_records, false),
 };
 
 static void scsi_tape_class_init(ObjectClass *klass, const void *data)
-- 
2.56.1


