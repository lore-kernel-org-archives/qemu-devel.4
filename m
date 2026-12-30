Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAEA606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfHP2CVH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVo-0001Mb-NE; Wed, 30 Dec 2026 01:50:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVm-0001Lw-FG
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:14 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVk-0000lw-FV
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:14 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f86bf51a28so3886405ad.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613411; x=1799218211; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5KTuz8Q5MlJENhLx2KpIjF/GJDtRJB+jIs1Ggx8KXB8=;
 b=JfHP2CVH6DbQj6LBlEqkklHpfTWNixebK2kDrEqNH7PMUrdO4pIrkeeni2tXg3e0k7
 Wndds45rzsHvWcXsFVdlPNmQgCRiw7ISqmnY61SAdxisQHLZXgu1xq7mRg/2ukEohqK6
 XQ414mdNbo7pMucDGrTfhXV+IaGuMzKi+EBot6CXKozJ3Ah/TCYCU/UH0iQWonybaTkV
 ULBWwBtPcKqN6xT6RbfJqLR7AB9TkwlSMj57nqk4ewtIF/8SZnGFaWa00VdkC2PQsCoO
 AI5xDb+QLDRYStkH4b36+6isDykiWvjaILrI2rQwvC3WJwX9mu9WfN1b/EUeHpDLWMrb
 HQTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613411; x=1799218211;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5KTuz8Q5MlJENhLx2KpIjF/GJDtRJB+jIs1Ggx8KXB8=;
 b=icwCacTFr5wuhkCb3JvoRQKJJU4AAKjlf1bbJzcISlA2wh8o36aK1vOpoYGuQ+vgDg
 qYtRqe399WJcTj4hm4biB97Os+vEcsLZVSAz4Jd42b0WnRMCV2sUu7sHJiUDu6DdGd0Q
 Irr83jU/6rl3f6XmCitM5WyBlIrZOBA8StKAiB7elDVBiUwypo3EJf4X92rRaKhxT+pw
 eD4DwncdwfJFRhxPaU+ngfnCqy5T74xX/sqEoPBhopWFaEQPfTF6DXYwDBwcQt9jiT+m
 oEjuWhrv53mX0xFL0534hpvlN9jed3kaEnJKRB5RUl7ZWGo0/+W298bOy5VLKVrQp4x4
 e1Yw==
X-Gm-Message-State: AB4q+uFFZBnCucCmB1F8BQOIbspQdon3VOUO7o0naKQ7DhPla1dZORnm
 VniLpRMTIF/PRX0jPnkEHMy8FcSt3FXuVNAfSHUqSbBagiihDy9D8iprXFSAT2F2rOs=
X-Gm-Gg: AZFdTZeNcCbjdBddAVHd+1wB6wBzcTKuFeFtTsMsnlCQeXuucqbUX5QCfcn0y/xGmcK
 znWanqWjLunPqynXFbPMXmj8v97bgmnfGofUZPO/5X+o6fL7rd6ssLafjfRhpKIVP8GBZ6fkszU
 Vd9B7mFAHwY4uFzCH/RG/+S4+m92IFuT7FJXUStGhmzbciIX0IoFMprCemU1IBuEdBO/QzhEHgi
 /Q7AqQbBSLdKsl3sPlXSD06AgCFW6Z87SB/hrZe4Lc+HUILaWDa/eQZVZohLWmtEF+t/522LgvO
 5LceLjoOQf2BG1MtL2WoYryNpOtFUnzEFAEbjpZ1xVsc2nfMz/+WCgrDWvZzTac3NZnz2NuV9Kd
 zsyPAmIywLjdI8WXaH5c8b9EURqu67vdpzaWkTHfcTOP1kzq43YYtR9VHY5XDXp5xbLBC9valHq
 DwQLSxhF8B+ID8ZbwfbN2j7/gG+mYH8xCnCMh4m2BBDRIP2a3BiVqHt9Lc1LF0hjUW4981vXiCe
 rrLNO8Na/KIUyDddQwgKICR08Z92SShzeQDS8I4V41IsPTRZma/q6IExt2bgj1di+1DlT2SufRB
 NV4CMDoBcjLUWHEU406I3eR6oy74sTTXZ7gzKX1Z0M/+skHObPvYN8l54R9X3g9dDaXerIvAmqn
 7V8hqaY/nyW5RtA/kPnqBX5J9wzQA7Q==
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:23a6 with SMTP id
 d9443c01a7336-2f772327f91mr213403105ad.41.1798613411084; 
 Tue, 29 Dec 2026 22:50:11 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.50.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:50:10 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 10/17] hw/scsi/scsi-tape: implement MODE SELECT
Date: Wed, 30 Dec 2026 12:17:47 +0530
Message-ID: <694630863fd42e4582bb6e31c693008444cb7b84.1798611984.git.equinoxisadev@gmail.com>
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

Add MODE SELECT(6) and MODE SELECT(10) to update fixed block length,
buffered mode, device configuration fields, and data compression state
atomically once the parameter list is validated.

Support PF=0 (SCSI-1 header and block descriptor form), validate the
block descriptor length bound for all values, and add the
scsi_tape_mode_select trace event.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c  | 110 +++++++++++++++++++++++++++++++++++++++++++
 hw/scsi/trace-events |   1 +
 2 files changed, 111 insertions(+)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 3f9832e144..9e77e22fa9 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -1127,6 +1127,100 @@ static int scsi_tape_emulate_mode_sense(SCSITapeReq *r, uint8_t *outbuf,
     return len;
 }
 
+/*
+ * MODE SELECT(6) and (10) parameter list.  The block length, the BUF
+ * bit, the device configuration fields and DCE are applied; other pages
+ * are accepted and ignored.  Nothing is changed unless the whole list is
+ * well-formed.
+ */
+static void scsi_tape_emulate_mode_select(SCSITapeReq *r, uint8_t *inbuf,
+                                          int len, bool ten)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    uint32_t block_size = s->block_size;
+    uint8_t cfg_flags = s->dev_cfg_flags;
+    uint8_t cfg_eod_flags = s->dev_cfg_eod_flags;
+    uint8_t cfg_sel_comp = s->dev_cfg_sel_comp;
+    bool compression = s->compression;
+    bool buffered;
+    int idx = ten ? 8 : 4;
+    int bd_len;
+
+    if (len < idx) {
+        goto invalid;
+    }
+    buffered = inbuf[ten ? 3 : 2] & TAPE_MODE_HDR_BUF;
+    bd_len = ten ? lduw_be_p(&inbuf[6]) : inbuf[3];
+
+    if (idx + bd_len > len) {
+        goto invalid;
+    }
+    if (bd_len >= 8) {
+        block_size = (inbuf[idx + 5] << 16) | (inbuf[idx + 6] << 8) |
+                     inbuf[idx + 7];
+        if (block_size > 0xffff) {
+            goto invalid;
+        }
+    }
+    idx += bd_len;
+
+    /*
+     * PF=0 (SCSI-1 form): apply the header and block descriptor only; do
+     * not parse trailing bytes as SCSI-2 mode pages.
+     */
+    if (!(r->req.cmd.buf[1] & 0x10)) {
+        len = idx;
+    }
+
+    while (idx < len) {
+        uint8_t page = inbuf[idx] & 0x3f;
+        uint8_t page_len;
+
+        if (page == 0) {
+            break;
+        }
+        if (idx + 1 >= len) {
+            goto invalid;
+        }
+        page_len = inbuf[idx + 1];
+        if (idx + 2 + page_len > len) {
+            goto invalid;
+        }
+        switch (page) {
+        case TAPE_MODE_PAGE_DEVICE_CONFIG:
+            if (page_len >= 14) {
+                cfg_flags = inbuf[idx + 8];
+                cfg_eod_flags = inbuf[idx + 10];
+                cfg_sel_comp = inbuf[idx + 14];
+            }
+            break;
+        case TAPE_MODE_PAGE_DATA_COMPRESSION:
+        case TAPE_MODE_PAGE_DATA_COMPRESSION_ALT:
+            if (page_len >= 2) {
+                compression = inbuf[idx + 2] & 0x80;
+            }
+            break;
+        default:
+            break;
+        }
+        idx += 2 + page_len;
+    }
+
+    s->block_size = block_size;
+    s->qdev.blocksize = block_size;
+    s->dev_cfg_flags = cfg_flags;
+    s->dev_cfg_eod_flags = cfg_eod_flags;
+    s->dev_cfg_sel_comp = cfg_sel_comp;
+    s->compression = compression;
+    s->buffered_mode = buffered;
+    trace_scsi_tape_mode_select(s->qdev.id, block_size, buffered,
+                                compression);
+    return;
+
+invalid:
+    scsi_tape_check_condition(r, SENSE_CODE(INVALID_PARAM));
+}
+
 static int scsi_tape_emulate_inquiry(SCSITapeReq *r, uint8_t *outbuf)
 {
     SCSITapeState *s = SCSI_TAPE(r->req.dev);
@@ -1194,6 +1288,8 @@ static bool scsi_tape_cmd_needs_no_medium(uint8_t opcode)
     case REQUEST_SENSE:
     case MODE_SENSE:
     case MODE_SENSE_10:
+    case MODE_SELECT:
+    case MODE_SELECT_10:
         return true;
     default:
         return false;
@@ -1283,6 +1379,15 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
                                               buf[0] == MODE_SENSE_10);
         break;
 
+    case MODE_SELECT:
+    case MODE_SELECT_10:
+        /* PF=0 is handled in scsi_tape_emulate_mode_select(); SP is ignored. */
+        if (req->cmd.xfer == 0) {
+            break;
+        }
+        r->awaiting_data_out = true;
+        return -(int32_t)req->cmd.xfer;
+
     default:
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
         break;
@@ -1329,6 +1434,11 @@ static void scsi_tape_write_data(SCSIRequest *req)
     case WRITE_6:
         scsi_tape_write6(r);
         break;
+    case MODE_SELECT:
+    case MODE_SELECT_10:
+        scsi_tape_emulate_mode_select(r, r->buf, req->cmd.xfer,
+                                      req->cmd.buf[0] == MODE_SELECT_10);
+        break;
     default:
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
         break;
diff --git a/hw/scsi/trace-events b/hw/scsi/trace-events
index ea2d55691c..b8f4c7da17 100644
--- a/hw/scsi/trace-events
+++ b/hw/scsi/trace-events
@@ -421,3 +421,4 @@ scsi_generic_pr_state_preempt(uint64_t key, uint8_t resv_type) "key=0x%" PRIx64
 # scsi-tape.c
 scsi_tape_read6(int target, int lun, uint32_t tag, int fixed, int sili, uint32_t xfer, uint32_t delivered, int ili, uint32_t info) "target %d lun %d tag 0x%x fixed %d sili %d xfer %u delivered %u ili %d info 0x%x"
 scsi_tape_mode_sense(int target, int ten, int page, int dbd, int len) "target %d MODE SENSE ten %d page 0x%02x dbd %d len %d"
+scsi_tape_mode_select(int target, uint32_t block_size, int buffered, int compression) "target %d MODE SELECT block_size %u buffered %d compression %d"
-- 
2.56.1


