Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EF2606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVSQWRjI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVd-0001BM-Cc; Wed, 30 Dec 2026 01:50:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVc-000199-1u
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:04 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVW-0007qZ-8P
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:02 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f47a86637fso35418965ad.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613396; x=1799218196; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5QlL2JwgVHZJOBJrDwQR93ssHkQiZ9H72DqiPcxlC4A=;
 b=SVSQWRjIvLdWvzoeHRH3Q/kQeloLKMDdcHF+3tWIMqEilSYJ4Zj4wSenMLVx9+hW5E
 xlbcN6dLjCfRpvSaT+Fo+n9VTJm6u1KMZDJx1F5K6oipYoR3YaNEnjGOV1x9jBcS1Dgr
 gto0NnYdqI5Xp2oScBkeMDa6eJCWiza/zn5U7tiVr8KR/WGaYcVO4L50Rr+VuI1j1PGv
 B+cpbZzIQWciJhjkNDoZiP3YRhRrkZTiyhle1LldAgp2wBIj3umxra+8qeL4wPpuweSU
 ozSjLGtqoimyD6XYogKwwMpBUTF1oG43v2Ht01fV/ggbiMdxqOXuwxaZbY9dmsSRs1tB
 J5cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613396; x=1799218196;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5QlL2JwgVHZJOBJrDwQR93ssHkQiZ9H72DqiPcxlC4A=;
 b=CS3gyfOR9j6SsrHvJwuO8UTiyFGY/z6gDovsnOyTx4r/Nw6f2bSGmjRzKg1mO/KwV/
 lKuLHOzzkIvYcx2MxlupZIsCC6o0IGnZgZaADcGJlwdF/3fc9LBBD36UNXJ0EW2jSmJp
 SHo4EvaKaFPaGwUv/1SYjoZFZT8qYSA1qAMkRJwX3lTo6Vv59VAkqB3JqWhkOhX82/mD
 T40aEbkjmI5taPg+i66B16K8hVpXCc0oxt7lLg4bzbkvoE4D7vaBeaUlKKd55lmogEWW
 Gd72EAJaHwnaNnVi4rJOWNEnw06deSw9uI9juDYKTLWtmiiDjKDCZKimLh9ZSYPzMLDK
 Cp9A==
X-Gm-Message-State: AB4q+uEl6+lcFMVs03Gf2ACGu/PtQx2IeA5x/UOmra645YvmnegawY3R
 UNOx6FzgnFUCmrYqdzFaYqEAEWwomjbeqQW1854zc9XF+nGqFBhYh+2mySyn6/7LjDA=
X-Gm-Gg: AZFdTZe1SqGrtZoVQsXInmIV/sJURne4UymgwCnPNyzb48V8TlHgn/Whhkwh4Bj89gG
 haD+wdSjI/pwJtNCIPpgeDReOiH+IF0HzEBHsB+bPY49I/b8NBntp+6yStKqLGcQp52MogvRgFZ
 BGrxJELzPF0fdSOhhAuHwKkoINTdm7/2lrvYEIgeYG7wcK62S7XLGdUILMYLeJYRyq4Z0L6QPAz
 jp0seCbkUk2TsJrvoljTq4xJAWFDH+3KW2PqpjRMIs58ZMncwssoM1H1zeLBfqbj7PQg7zyzNsI
 FXgoYRUrFe62XNLlyvoJ261uYxF/GaGZOJhu/vAf9+57DBwuY2ppr6WX1FYFHiPKdK9whYryJEp
 a+g4V/KSfo7RijLIEhOUOBPkXeO3cLLtW9dKOHEBHJeazanhxxxJzsRUABu0FAJ4A2lx/AUDb3s
 H0jYqbHpbX/Y3Qip0QVR+UhZvaiewJ0vjZNLbJhrPo0eMoKl2jPao3IqK1KD/LFYWdKxCz0prd6
 M7RWaYY53r6YMRK3GJN/5Gn1mLGZxFSvCDp+Zh7LCdvdVHfFFd6ZM7zg2pV6jOlmApNKGx7/euS
 reyWXqMnhU7m0JVOis4C4BCEBsmdhOGLd09voeYT2ZE9/XP/eKMz8sNmADlrTOtoMHNmYg1jp0c
 91EXobJpi
X-Received: by 2002:a17:903:189:b0:2f1:8f60:3b88 with SMTP id
 d9443c01a7336-2f772387321mr209042535ad.53.1798613396242; 
 Tue, 29 Dec 2026 22:49:56 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.49.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:49:55 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 06/17] hw/scsi/scsi-tape: implement WRITE(6) with EOM and
 error handling
Date: Wed, 30 Dec 2026 12:17:43 +0530
Message-ID: <115775e654dfaabab62ab09a50f4af4b4992256f.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x62f.google.com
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

Add WRITE(6) in variable and fixed-block modes, image resizing via
BLK_PERM_RESIZE, capacity-mb enforcement, early-warning zone reporting,
exact extent tracking, and data-out revalidation when write buffers
arrive.

Return 0 or a negative errno from scsi_tape_grow(),
scsi_tape_write_record(), and scsi_tape_mark_end() so capacity overflow
reports VOLUME_OVERFLOW + EOM with residue while host block-layer I/O
errors (including failures writing the trailing end-of-medium marker)
report SENSE_CODE(IO_ERROR).

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
[Vemasani Karthikeya Naidu: propagate host I/O errno on write and EOM paths]
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c | 266 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 265 insertions(+), 1 deletion(-)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 304e466bf0..9f22f4a372 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -88,6 +88,11 @@ struct SCSITapeState {
     /* Fixed-mode reads cut blocks across records ("join-records"). */
     bool join_records;
 
+    /* Medium capacity in MiB of image file, 0 for unlimited. */
+    uint32_t capacity_mb;
+    /* The image may be grown (BLK_PERM_RESIZE is held). */
+    bool can_resize;
+
     /* Exact host-file byte length for raw and qcow2-over-file backends. */
     bool has_exact_len;
     uint64_t exact_len;
@@ -111,6 +116,8 @@ typedef struct SCSITapeReq {
      * parsed and the status is reported once the data phase is over.
      */
     bool deferred_check;
+    /* A data-out command is waiting for its data to be transferred. */
+    bool awaiting_data_out;
 } SCSITapeReq;
 
 /* .tap record layer */
@@ -175,6 +182,13 @@ static void scsi_tape_refresh_exact_length(SCSITapeState *s)
     qapi_free_BlockDeviceInfo(info);
 }
 
+static void scsi_tape_note_extent(SCSITapeState *s, uint64_t end)
+{
+    if (s->has_exact_len && end > s->exact_len) {
+        s->exact_len = end;
+    }
+}
+
 /* Look at the record header at s->pos without moving. */
 static SCSITapeRecKind scsi_tape_peek_record(SCSITapeState *s,
                                              uint32_t *data_len)
@@ -251,6 +265,130 @@ static void scsi_tape_sync_to_record_boundary(SCSITapeState *s)
     }
 }
 
+/*
+ * Writing.  The image grows as records are written, up to "capacity-mb"
+ * if that is set.  Growing needs BLK_PERM_RESIZE on our own BlockBackend,
+ * which blkconf_apply_backend_options() does not take, so it is asked for
+ * whenever a writable medium is mounted.
+ */
+static void scsi_tape_note_mount(SCSITapeState *s)
+{
+    BlockBackend *blk = s->qdev.conf.blk;
+    uint64_t perm, shared;
+
+    blk_get_perm(blk, &perm, &shared);
+    s->can_resize = (perm & BLK_PERM_WRITE) &&
+                    blk_set_perm(blk, perm | BLK_PERM_RESIZE, shared,
+                                 NULL) == 0;
+}
+
+static uint64_t scsi_tape_capacity(SCSITapeState *s)
+{
+    return (uint64_t)s->capacity_mb * MiB;
+}
+
+/* Make the image at least @new_len bytes long. */
+static int scsi_tape_grow(SCSITapeState *s, uint64_t new_len)
+{
+    BlockBackend *blk = s->qdev.conf.blk;
+    uint64_t cap = scsi_tape_capacity(s);
+    int64_t cur = blk_getlength(blk);
+
+    if (cur < 0) {
+        return cur;
+    }
+    if (cap && new_len > cap) {
+        return -ENOSPC;
+    }
+    if ((uint64_t)cur >= new_len) {
+        return 0;
+    }
+    if (!s->can_resize) {
+        return -ENOSPC;
+    }
+    return blk_truncate(blk, new_len, false, PREALLOC_MODE_OFF, 0, NULL);
+}
+
+/* Early warning: less than this much capacity is left after a write. */
+#define SCSI_TAPE_EARLY_WARNING         (4 * MiB)
+
+static bool scsi_tape_early_warning(SCSITapeState *s)
+{
+    uint64_t cap = scsi_tape_capacity(s);
+
+    return cap && (cap <= s->pos ||
+                   cap - s->pos <= SCSI_TAPE_EARLY_WARNING);
+}
+
+/*
+ * Write one data record at s->pos.  Room is made first, for the record
+ * and for the end-of-medium word behind it, so a failure leaves neither
+ * a partial record nor a moved position behind.
+ */
+static int scsi_tape_write_record(SCSITapeState *s, const uint8_t *data,
+                                  uint32_t len)
+{
+    BlockBackend *blk = s->qdev.conf.blk;
+    uint8_t hdr[4];
+    uint8_t pad = 0;
+    int ret;
+
+    ret = scsi_tape_grow(s, s->pos + scsi_tape_record_size(len) + 4);
+    if (ret < 0) {
+        return ret;
+    }
+    stl_le_p(hdr, len);
+    ret = blk_pwrite(blk, s->pos, 4, hdr, 0);
+    if (ret < 0) {
+        return ret;
+    }
+    if (len) {
+        ret = blk_pwrite(blk, s->pos + 4, len, data, 0);
+        if (ret < 0) {
+            return ret;
+        }
+    }
+    if (len & 1) {
+        ret = blk_pwrite(blk, s->pos + 4 + len, 1, &pad, 0);
+        if (ret < 0) {
+            return ret;
+        }
+    }
+    ret = blk_pwrite(blk, s->pos + 4 + len + (len & 1), 4, hdr, 0);
+    if (ret < 0) {
+        return ret;
+    }
+    scsi_tape_skip_data(s, len);
+    scsi_tape_note_extent(s, s->pos);
+    return 0;
+}
+
+/*
+ * Mark end of data after a write, without moving.  Like on a real tape,
+ * anything that was recorded beyond the write position is no longer
+ * reachable.  The marker also matters because the block layer sizes an
+ * image in 512-byte sectors and reads the tail of the last sector as
+ * zeros, which would otherwise look like filemarks.  Every write makes
+ * room for the marker, so it is written even when the tape is full.
+ */
+static int scsi_tape_mark_end(SCSITapeState *s)
+{
+    uint8_t word[4];
+    int ret;
+
+    ret = scsi_tape_grow(s, s->pos + 4);
+    if (ret < 0) {
+        return ret;
+    }
+    stl_le_p(word, TAP_END_MEDIUM);
+    ret = blk_pwrite(s->qdev.conf.blk, s->pos, 4, word, 0);
+    if (ret < 0) {
+        return ret;
+    }
+    scsi_tape_note_extent(s, s->pos + 4);
+    return 0;
+}
+
 /* Sense data */
 
 static const SCSISense scsi_tape_sense_filemark = {
@@ -272,9 +410,19 @@ static const SCSISense scsi_tape_sense_bop = {
  */
 static uint8_t scsi_tape_eod_bits(SCSITapeState *s)
 {
-    return s->eom_at_eod ? SENSE_EOM : 0;
+    return (s->eom_at_eod || scsi_tape_early_warning(s)) ? SENSE_EOM : 0;
 }
 
+/* END-OF-PARTITION/MEDIUM DETECTED: data could not be written. */
+static const SCSISense scsi_tape_sense_overflow = {
+    .key = VOLUME_OVERFLOW, .asc = 0x00, .ascq = 0x02
+};
+
+/* END-OF-PARTITION/MEDIUM DETECTED: written, but past early warning. */
+static const SCSISense scsi_tape_sense_early_warning = {
+    .key = NO_SENSE, .asc = 0x00, .ascq = 0x02
+};
+
 static void scsi_tape_check_condition(SCSITapeReq *r, SCSISense sense)
 {
     scsi_req_build_sense(&r->req, sense);
@@ -665,6 +813,76 @@ static int scsi_tape_read6(SCSITapeReq *r, uint8_t *cdb)
     return scsi_tape_read6_variable(r, xfer, sili);
 }
 
+/* WRITE(6), called once the data has arrived in r->buf. */
+static void scsi_tape_write6(SCSITapeReq *r)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    bool fixed = r->req.cmd.buf[1] & 0x01;
+    uint32_t xfer = r->req.cmd.xfer;
+    uint32_t residue = 0;
+    int ret = 0;
+    int end_ret;
+
+    if (!s->loaded) {
+        scsi_tape_check_condition(r, SENSE_CODE(NO_MEDIUM));
+        return;
+    }
+    if (!blk_is_writable(s->qdev.conf.blk)) {
+        scsi_tape_check_condition(r, SENSE_CODE(WRITE_PROTECTED));
+        return;
+    }
+    if (fixed && (s->block_size == 0 || (xfer % s->block_size) != 0)) {
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+        return;
+    }
+
+    scsi_tape_sync_to_record_boundary(s);
+
+    if (fixed) {
+        /* One record per block. */
+        uint32_t blocks = xfer / s->block_size;
+        uint32_t i;
+
+        for (i = 0; i < blocks; i++) {
+            ret = scsi_tape_write_record(s, r->buf + i * s->block_size,
+                                         s->block_size);
+            if (ret < 0) {
+                residue = blocks - i;
+                break;
+            }
+        }
+    } else {
+        ret = scsi_tape_write_record(s, r->buf, xfer);
+        if (ret < 0) {
+            residue = xfer;
+        }
+    }
+    end_ret = scsi_tape_mark_end(s);
+
+    if (ret < 0) {
+        if (ret == -ENOSPC) {
+            scsi_tape_check_condition_info(r, scsi_tape_sense_overflow,
+                                           SENSE_EOM, residue);
+        } else {
+            scsi_tape_check_condition(r, SENSE_CODE(IO_ERROR));
+        }
+        return;
+    }
+    if (end_ret < 0) {
+        scsi_tape_check_condition(r, SENSE_CODE(IO_ERROR));
+        return;
+    }
+
+    /*
+     * The data is on the medium, but the early-warning zone has been
+     * entered: CHECK CONDITION with NO SENSE and EOM, INFORMATION 0.
+     */
+    if (scsi_tape_early_warning(s)) {
+        scsi_tape_check_condition_info(r, scsi_tape_sense_early_warning,
+                                       SENSE_EOM, 0);
+    }
+}
+
 static int scsi_tape_emulate_inquiry(SCSITapeReq *r, uint8_t *outbuf)
 {
     SCSITapeState *s = SCSI_TAPE(r->req.dev);
@@ -714,6 +932,7 @@ static bool scsi_tape_xfer_refused(const SCSIRequest *req, const uint8_t *buf)
 {
     switch (buf[0]) {
     case READ_6:
+    case WRITE_6:
         if (buf[1] & 0x01) {
             return req->cmd.xfer > SCSI_TAPE_MAX_FIXED_XFER;
         }
@@ -789,6 +1008,21 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
         buflen = scsi_tape_read6(r, buf);
         break;
 
+    case WRITE_6:
+        if ((buf[1] & 0x01) && scsi_tape_fixed_without_length(s, buf)) {
+            scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+            break;
+        }
+        if (!blk_is_writable(s->qdev.conf.blk)) {
+            scsi_tape_check_condition(r, SENSE_CODE(WRITE_PROTECTED));
+            break;
+        }
+        if (req->cmd.xfer == 0) {
+            break;
+        }
+        r->awaiting_data_out = true;
+        return -(int32_t)req->cmd.xfer;
+
     default:
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
         break;
@@ -820,6 +1054,31 @@ static void scsi_tape_read_data(SCSIRequest *req)
     scsi_req_complete(req, r->deferred_check ? CHECK_CONDITION : GOOD);
 }
 
+static void scsi_tape_write_data(SCSIRequest *req)
+{
+    SCSITapeReq *r = DO_UPCAST(SCSITapeReq, req, req);
+
+    if (r->awaiting_data_out) {
+        /* First call: fetch the data; the HBA calls back when it is in. */
+        r->awaiting_data_out = false;
+        scsi_req_data(req, req->cmd.xfer);
+        return;
+    }
+
+    switch (req->cmd.buf[0]) {
+    case WRITE_6:
+        scsi_tape_write6(r);
+        break;
+    default:
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
+        break;
+    }
+
+    if (req->status == -1) {
+        scsi_req_complete(req, GOOD);
+    }
+}
+
 static uint8_t *scsi_tape_get_buf(SCSIRequest *req)
 {
     SCSITapeReq *r = DO_UPCAST(SCSITapeReq, req, req);
@@ -839,6 +1098,7 @@ static const SCSIReqOps scsi_tape_reqops = {
     .free_req     = scsi_tape_free_request,
     .send_command = scsi_tape_send_command,
     .read_data    = scsi_tape_read_data,
+    .write_data   = scsi_tape_write_data,
     .get_buf      = scsi_tape_get_buf,
 };
 
@@ -865,6 +1125,9 @@ static void scsi_tape_realize(SCSIDevice *dev, Error **errp)
                                        errp)) {
         return;
     }
+    if (!read_only) {
+        scsi_tape_note_mount(s);
+    }
 
     if (!s->vendor) {
         s->vendor = g_strdup(SCSI_TAPE_DEFAULT_VENDOR);
@@ -894,6 +1157,7 @@ static const Property scsi_tape_properties[] = {
     DEFINE_PROP_STRING("ver", SCSITapeState, ver),
     DEFINE_PROP_BOOL("eom-at-eod", SCSITapeState, eom_at_eod, false),
     DEFINE_PROP_BOOL("join-records", SCSITapeState, join_records, false),
+    DEFINE_PROP_UINT32("capacity-mb", SCSITapeState, capacity_mb, 0),
 };
 
 static void scsi_tape_class_init(ObjectClass *klass, const void *data)
-- 
2.56.1


