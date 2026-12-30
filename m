Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12B6606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyyzLOu0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVr-0001Mu-HO; Wed, 30 Dec 2026 01:50:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVq-0001Mg-4T
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:18 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVo-0001Hw-8b
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:17 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f717c96531so41667135ad.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613415; x=1799218215; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1t7iGd9tp8YL/N5OxYPIj0eGT5UEY5DQ2vXx+DKaWAo=;
 b=cyyzLOu0k5wE/TfYPpGxPOpk9NiJa5nVdaHbHiK5HIIvPIJ/lH58nhPN9EPlCJB5bH
 OsklHfvx0miASKKXgWHUV0AqtWRxfbB3hck9DVS9uZszd+0GY6oavmY7HWXzaNpBjF+6
 7noIUnB8q1O53Suso05q0RkBmNejA8PC7fsLS3D3GG11WtAHRQ29R5SdG3JnOB1BBa1P
 U2hwEb4CbjDa/V2lOBhc3osiUaBZUgaes2V1lE04qjNBfVo+moXLVTnsfyJra58LyUhA
 oiIb1au1+f2JFmp84Uj244AET1e+AXxDc+byPIgnpRuVHSWEzFMFXy/QxD3zPs0SWuHK
 SJkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613415; x=1799218215;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1t7iGd9tp8YL/N5OxYPIj0eGT5UEY5DQ2vXx+DKaWAo=;
 b=iT6eWOFgdoOeubPW6juAMUkwcrboZexZ5pKJ/WXAT0GmlSqhIBs54Ih4wrH8aVUUV6
 ofsJA7cNUklqeoK9U4GfD5Oaden4ShAduWSF6jOaglwQs4ZMDc/V0AzELTuoJ2RPlS0B
 L36pq54LrcMrpav+WY4LN1/saKwjvCg1FgxKZQ8bUzBbaTZVlbkkCSlE5co9tdseF2h0
 8lSfKWUS2/kbT6W+2pnX7+1GMU8Rb6TsuiVv+kp5GyTsDB2GPORxyyWDezv01RAIXQ0n
 C/21htwANMzHY1+BQJI9KJ4ZzisjtJhT89jFtlk7RkFh0JI7bHek9RsA0UPix6fh3DiI
 5HAg==
X-Gm-Message-State: AB4q+uEEg24WSu3M8WP3UmcBWDPhY9kDiintsamuZrFq7EgnJqAyhAni
 2DquZSv7aUjIvOOCDuzIxTsRXUNO0sfUpmNpFgkQcFxlXDw3wlqNN28IY/VnCLZAJXY=
X-Gm-Gg: AZFdTZevgIGCJSi+e/quvGenYMrW5T0xM5eFU1DPVi2gtjBzmN5BW8z41xaEVs8tMrs
 s8hw4OJbI5nUBLtyS7eIkQlmk4RLtFH21P8VQog+Ca6vUgvfxMstetSg1DSIN29vfV2VUUxEKBW
 UEGI14V2oaby13v106Ys3nbfqHgUFTdD0OpvS7mUuzOSNdFi8fduzh8i4tjiV5BB812mcXUzpr1
 kaiT/MAZ2soB4pca2thRXEPQY0dt68enLWJ/6OaVd8+HHvWSd09mNW5lXRQABREcmDmjKf48ETO
 np0/84YGrIu0jYozUWtLJN9J6WQZnfqJfpNUTH2pPCyqzCHI3gsIdJfpzE9kxqFPLLj2A1aJIB2
 zta5YD+KDoZbSbb53ukAYEkb2DZpSR14ZkzvPB2RgtN7xHBRQ/rJEb3zOKaoPbcc8dlTvlUbpPV
 8HnhmSlZue1k8iURG3eKK7n6BsGURoo8Qkxi5zy3blB83ltki9Cad+goyGu+ub1SKGqbxsaFcHB
 ToxYreFi47yE0l9nMMsZgwzdQXc8TQ9clTPYVO1Vw9UXP61+W6hzpJRZ9NzGs8Wa9CQtx9A2V8+
 urWPDewqtG2v4kZNPL2LUeEVZVWnTGpVvYSoADrwuhpDddPKqgl21J2Fg78bikMwD/6c+p79Lrg
 6UBnWYG39
X-Received: by 2002:a17:902:ce8d:b0:2f5:335:9ccf with SMTP id
 d9443c01a7336-2f77214863cmr197386285ad.44.1798613414804; 
 Tue, 29 Dec 2026 22:50:14 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.50.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:50:14 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 11/17] hw/scsi/scsi-tape: implement LOG SENSE
Date: Wed, 30 Dec 2026 12:17:48 +0530
Message-ID: <478d6a6cee76ace82a2f1a085f2ad29b4cc142d7.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x62d.google.com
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

Add LOG SENSE for supported log pages (0x00), write error counters
(0x02), and read error counters (0x03), tracking bytes read and bytes
written during READ(6) and WRITE(6) and adding the scsi_tape_log_sense
trace event.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c  | 64 ++++++++++++++++++++++++++++++++++++++++++++
 hw/scsi/trace-events |  1 +
 2 files changed, 65 insertions(+)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 9e77e22fa9..180a3dfa55 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -107,6 +107,10 @@ struct SCSITapeState {
     bool compression;           /* DCE, data compression pages */
     bool buffered_mode;         /* BUF, mode parameter header */
 
+    /* Counters for LOG SENSE. */
+    uint64_t bytes_read;
+    uint64_t bytes_written;
+
     char *vendor;
     char *product;
     char *ver;
@@ -367,6 +371,7 @@ static int scsi_tape_write_record(SCSITapeState *s, const uint8_t *data,
     }
     scsi_tape_skip_data(s, len);
     scsi_tape_note_extent(s, s->pos);
+    s->bytes_written += len;
     return 0;
 }
 
@@ -707,6 +712,7 @@ static int scsi_tape_read6_fixed(SCSITapeReq *r, uint32_t want)
     }
 
     r->buflen = got;
+    s->bytes_read += got;
     if (stopped) {
         /*
          * INFORMATION is the number of blocks not read.  An
@@ -789,6 +795,7 @@ static int scsi_tape_read6_variable(SCSITapeReq *r, uint32_t xfer, bool sili)
     }
     scsi_tape_skip_data(s, len);
     r->buflen = n;
+    s->bytes_read += n;
 
     /*
      * Incorrect length: with SILI clear, a record shorter or longer than
@@ -1221,6 +1228,59 @@ invalid:
     scsi_tape_check_condition(r, SENSE_CODE(INVALID_PARAM));
 }
 
+/* Log pages */
+
+static uint8_t *scsi_tape_log_param(uint8_t *p, uint16_t code, int size,
+                                    uint64_t value)
+{
+    stw_be_p(&p[0], code);
+    p[2] = 0;
+    p[3] = size;
+    if (size == 8) {
+        stq_be_p(&p[4], value);
+    } else {
+        stl_be_p(&p[4], value);
+    }
+    return p + 4 + size;
+}
+
+/*
+ * LOG SENSE: supported pages (0x00), write error counters (0x02) and
+ * read error counters (0x03).  The emulated medium has no errors, so only
+ * the bytes-processed counters move.
+ */
+static int scsi_tape_emulate_log_sense(SCSITapeReq *r, uint8_t *outbuf)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    uint8_t page = r->req.cmd.buf[2] & 0x3f;
+    uint8_t *p = outbuf + 4;
+    uint64_t bytes;
+
+    switch (page) {
+    case 0x00:
+        *p++ = 0x00;
+        *p++ = 0x02;
+        *p++ = 0x03;
+        break;
+    case 0x02:
+    case 0x03:
+        bytes = page == 0x02 ? s->bytes_written : s->bytes_read;
+        p = scsi_tape_log_param(p, 0x0003, 4, 0);      /* errors corrected */
+        p = scsi_tape_log_param(p, 0x0005, 8, bytes);  /* bytes processed */
+        p = scsi_tape_log_param(p, 0x0006, 4, 0);      /* uncorrected */
+        break;
+    default:
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+        return -1;
+    }
+
+    outbuf[0] = page;
+    outbuf[1] = 0;
+    stw_be_p(&outbuf[2], p - outbuf - 4);
+    trace_scsi_tape_log_sense(s->qdev.id, page, p - outbuf);
+    return p - outbuf;
+}
+
 static int scsi_tape_emulate_inquiry(SCSITapeReq *r, uint8_t *outbuf)
 {
     SCSITapeState *s = SCSI_TAPE(r->req.dev);
@@ -1388,6 +1448,10 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
         r->awaiting_data_out = true;
         return -(int32_t)req->cmd.xfer;
 
+    case LOG_SENSE:
+        buflen = scsi_tape_emulate_log_sense(r, outbuf);
+        break;
+
     default:
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
         break;
diff --git a/hw/scsi/trace-events b/hw/scsi/trace-events
index b8f4c7da17..8307bcf606 100644
--- a/hw/scsi/trace-events
+++ b/hw/scsi/trace-events
@@ -422,3 +422,4 @@ scsi_generic_pr_state_preempt(uint64_t key, uint8_t resv_type) "key=0x%" PRIx64
 scsi_tape_read6(int target, int lun, uint32_t tag, int fixed, int sili, uint32_t xfer, uint32_t delivered, int ili, uint32_t info) "target %d lun %d tag 0x%x fixed %d sili %d xfer %u delivered %u ili %d info 0x%x"
 scsi_tape_mode_sense(int target, int ten, int page, int dbd, int len) "target %d MODE SENSE ten %d page 0x%02x dbd %d len %d"
 scsi_tape_mode_select(int target, uint32_t block_size, int buffered, int compression) "target %d MODE SELECT block_size %u buffered %d compression %d"
+scsi_tape_log_sense(int target, int page, int len) "target %d LOG SENSE page 0x%02x len %d"
-- 
2.56.1


