Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F69606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzOPezXy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVd-0001BI-AI; Wed, 30 Dec 2026 01:50:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVb-00018f-Oj
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:03 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVU-0007He-BN
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:00 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f79ad9e321so43304255ad.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613392; x=1799218192; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hl2Fj+LFhskeM0Nk5NOtlpfuYXAG3fOeMOH1yRJy/jE=;
 b=dzOPezXyqZNeALgnIs1tN65OZUZe0UiH+b4vEaK2e5kHSuIbVqXYmZWbqjCiQYQh3/
 qlooUDZBFZCYlxVZ0r82KR+gDp9upuJHS5abvI11sHBuaul1cOut0kAqE/sM0AymJ+KY
 D6L97VLG1Ps0I0IMqGR8NAbQjMEKbw2TtZE6WZkWR5a17hO9SUsBzBFuTU+is3VVbHd5
 Zg0aHMnfvZdXj3mW97HX+rRRv+cDsoafvcVYWuohKYTPpbkCJfl4lkbDWSS3og6Xiq6V
 UuWmPhrtc0ggSaNsNEspqLCHrFChuX1n59VWMALkLEOVP1a8X2zy1kwfzs4lpdlYSbRG
 pg2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613392; x=1799218192;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hl2Fj+LFhskeM0Nk5NOtlpfuYXAG3fOeMOH1yRJy/jE=;
 b=VuuMoDBiME3mArDbOnTr3j1OFG7TtsUu7M/04c1D8XXL3PHHnfQG45S33xEZGYwVft
 LrUzRW4bR+NPySPRG0yrs3wYcNhTzPf2+gDr0DKiby+dGpw2sN17RA5vnnPgtQbLSrkf
 p+ok2pSJtMoyajPGguCrqw7a1sPIPYXBaUgs03nLU9EYAbxejp1C7bY6cQ/5SBqNnueO
 X2FvgSVVdUVfI2x9ndaE4IS5BI7yIv1NcTVebhKbelqREFkARA6hq0cRtgsfwKuCCGsw
 kWO6VqMDDEGLIYoyRUvJmlAtEazBdVHHWJMmSvLHdkMgSqnQDrH9TeG/a6Rz+BVWxVkn
 mzfw==
X-Gm-Message-State: AB4q+uG7ifxtES9Ly2I+bINz9sQI20vc/ZQUogE2vt/dEWCyv7YkoT2Q
 puUWn+GuiGe98/ZXJ5/Ir+BHSK44KTW8x9fOQ1T8xblSznBhjcLE2Y1fVxju78SjkgM=
X-Gm-Gg: AZFdTZcDEnsZAdtxVn1mjQ6VHGJfAq+8TghQdp0OnYEH4EVLdIKeCoOcmoGqGzIDU1h
 i7fiq6s0uIbjTA0SY7as7OsZnV4NPwmOpiklCwghrwCTbTXqK6rzMWkbqudrNyirCmEXFTqqV0d
 /zCz9kLFckIJPH8PYm7WYovsXhbfN/bMaGIPQXJmvXOK1wdwWkoRUQCzOhcxeV8E+qCXFGn/Jtg
 /Jivx9DbIzPvocFPL6Xxsl/tk5XDFgv6SpfZ2+pBjPJ+hPcAN1EhPDfNLbGNZzzizdw9Cq6xBVR
 wl8X9+JzA8UyxL/wQnMyb2QqY8/xrAWp8wJjDcyS0P1IIY7Xe5+12JL3QX44+iEjITVNxIXTnFp
 ixFy1R4LwOO434b5LgJf3zg15Z7fxpca78ohZr5kKvOTefYyK2EcK2mpZlG+UYMXFI85oPvEpmy
 Yy4nhWqZkLHRdlMM94DsDTj982mOJNQt3+B1PKLG2iaFpv+N/AL0nwwm3XJQNX68BUijWCB8UO4
 VGcF4q32EGK6A1ewjIbmSS58jIcLid37sAx8DtbbwYzxRYz8IFzUUYqhiauwT7OMFrJDTH47NcC
 Y3bOZwa/p1DqDjyXnfSdSOMNRc8OOyftozskvQrd7SfUjQuv8WS6z89CWPpQE+IY0BuZKD4sDln
 MU8EAZMAq
X-Received: by 2002:a17:903:166e:b0:2f5:a1cd:62ed with SMTP id
 d9443c01a7336-2f77215fdb0mr237849165ad.53.1798613392487; 
 Tue, 29 Dec 2026 22:49:52 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.49.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:49:52 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 05/17] hw/scsi/scsi-tape: implement SPACE and REWIND
Date: Wed, 30 Dec 2026 12:17:42 +0530
Message-ID: <8a7c36371982e082ed46bbd19ee8e032b4291b4c.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x633.google.com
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

Add REWIND and forward/backward SPACE over blocks (code 0) and
filemarks (code 1), using the SIMH .tap record trailers for reverse
positioning.

Treat zero-count SPACE as a no-op leaving intra-record position
unchanged, and report BEGINNING-OF-PARTITION/MEDIUM DETECTED with EOM
and a non-negative residue when reverse SPACE reaches BOP.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c | 150 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 148 insertions(+), 2 deletions(-)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 25b33e76cd..304e466bf0 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -19,6 +19,7 @@
 #include "qemu/osdep.h"
 #include <glib/gstdio.h>
 #include "qapi/error.h"
+#include "qemu/bitops.h"
 #include "qemu/bswap.h"
 #include "qemu/cutils.h"
 #include "qemu/module.h"
@@ -225,6 +226,12 @@ static void scsi_tape_skip_gap(SCSITapeState *s)
     s->pos += 4;
 }
 
+static void scsi_tape_rewind(SCSITapeState *s)
+{
+    s->pos = 0;
+    s->rec_consumed = 0;
+}
+
 /*
  * Commands that count whole records (SPACE, variable-mode READ) cannot
  * start in the middle of a record.  If a fixed-mode READ with
@@ -254,6 +261,11 @@ static const SCSISense scsi_tape_sense_eod = {
     .key = BLANK_CHECK, .asc = 0x00, .ascq = 0x05
 };
 
+/* BEGINNING-OF-PARTITION/MEDIUM DETECTED: reverse SPACE reached BOT. */
+static const SCSISense scsi_tape_sense_bop = {
+    .key = NO_SENSE, .asc = 0x00, .ascq = 0x04
+};
+
 /*
  * EOM accompanies end of data only at or after early warning (SCSI-2
  * 10.2.4 and 10.2.12); with "eom-at-eod" it is set every time.
@@ -304,6 +316,132 @@ static void scsi_tape_defer_check_condition(SCSITapeReq *r, SCSISense sense)
 
 /* Commands */
 
+static void scsi_tape_space(SCSITapeReq *r, uint8_t *cdb)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    BlockBackend *blk = s->qdev.conf.blk;
+    uint8_t code = cdb[1] & 0x07;
+    int32_t count = sextract32(ldl_be_p(&cdb[1]), 0, 24);
+    int32_t done = 0;
+    SCSISense sense = SENSE_CODE(NO_SENSE);
+    uint8_t bits = 0;
+    bool stopped = false;
+    bool at_bop = false;
+
+    /* Only spacing over blocks (0) and filemarks (1) is implemented. */
+    if (code != 0 && code != 1) {
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+        return;
+    }
+
+    /* SCSI-2 10.2.12: a zero count shall not change logical position. */
+    if (count == 0) {
+        return;
+    }
+
+    scsi_tape_sync_to_record_boundary(s);
+
+    /* Forward, towards end of partition. */
+    while (done < count && !stopped) {
+        uint32_t len = 0;
+
+        switch (scsi_tape_peek_record(s, &len)) {
+        case TAP_REC_DATA:
+            scsi_tape_skip_data(s, len);
+            if (code == 0) {
+                done++;
+            }
+            break;
+        case TAP_REC_ERASE_GAP:
+            scsi_tape_skip_gap(s);
+            break;
+        case TAP_REC_FILEMARK:
+            scsi_tape_skip_filemark(s);
+            if (code == 1) {
+                done++;
+            } else {
+                sense = scsi_tape_sense_filemark;
+                bits = SENSE_FILEMARK;
+                stopped = true;
+            }
+            break;
+        case TAP_REC_END_MEDIUM:
+            sense = scsi_tape_sense_eod;
+            bits = scsi_tape_eod_bits(s);
+            stopped = true;
+            break;
+        case TAP_REC_IOERR:
+            sense = SENSE_CODE(IO_ERROR);
+            stopped = true;
+            break;
+        }
+    }
+
+    /*
+     * Backward, towards beginning of partition.  The .tap trailer makes
+     * this possible without an index: the word before s->pos is either a
+     * marker or the length of the record that ends there.
+     */
+    while (done > count && !stopped) {
+        uint8_t word[4];
+        uint32_t raw;
+        uint64_t size;
+
+        if (s->pos < 4) {
+            /* Beginning of partition reached. */
+            sense = scsi_tape_sense_bop;
+            bits = SENSE_EOM;
+            at_bop = true;
+            stopped = true;
+            break;
+        }
+        if (blk_pread(blk, s->pos - 4, 4, word, 0) < 0) {
+            sense = SENSE_CODE(IO_ERROR);
+            stopped = true;
+            break;
+        }
+        raw = ldl_le_p(word);
+        switch (raw) {
+        case TAP_TAPEMARK:
+            s->pos -= 4;
+            if (code == 1) {
+                done--;
+            } else {
+                sense = scsi_tape_sense_filemark;
+                bits = SENSE_FILEMARK;
+                stopped = true;
+            }
+            break;
+        case TAP_ERASE_GAP:
+        case TAP_END_MEDIUM:
+            s->pos -= 4;
+            break;
+        default:
+            size = scsi_tape_record_size(raw & TAP_LEN_MASK);
+            if (size > s->pos) {
+                sense = SENSE_CODE(IO_ERROR);
+                stopped = true;
+                break;
+            }
+            s->pos -= size;
+            if (code == 0) {
+                done--;
+            }
+            break;
+        }
+    }
+
+    if (stopped) {
+        /*
+         * INFORMATION is the unspaced count: non-negative at BOP
+         * (SCSI-2 10.2.12), requested minus done otherwise.
+         */
+        uint32_t residue = at_bop ? (uint32_t)(done - count) :
+                                    (uint32_t)(count - done);
+        scsi_tape_check_condition_info(r, sense, bits, residue);
+    }
+}
+
 /*
  * Fixed-mode READ(6): @want bytes is the requested number of blocks times
  * the block length.  Each record is one block.  A record of any other
@@ -638,6 +776,15 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
         buflen = scsi_tape_emulate_read_block_limits(outbuf);
         break;
 
+    case REWIND:
+        /* The rewind completes before status, whether or not Immed is set */
+        scsi_tape_rewind(s);
+        break;
+
+    case SPACE:
+        scsi_tape_space(r, buf);
+        break;
+
     case READ_6:
         buflen = scsi_tape_read6(r, buf);
         break;
@@ -731,8 +878,7 @@ static void scsi_tape_realize(SCSIDevice *dev, Error **errp)
 
     s->qdev.type = TYPE_TAPE;
     s->qdev.blocksize = s->block_size;
-    s->pos = 0;
-    s->rec_consumed = 0;
+    scsi_tape_rewind(s);
     s->loaded = blk_is_inserted(s->qdev.conf.blk);
     if (s->loaded) {
         scsi_tape_refresh_exact_length(s);
-- 
2.56.1


