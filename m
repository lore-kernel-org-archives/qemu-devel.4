Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CC6606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/ioY+af
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVk-0001LO-4x; Wed, 30 Dec 2026 01:50:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVi-0001KE-TG
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:10 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVg-0000Eg-Qg
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:10 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f76bb5e893so58738425ad.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613407; x=1799218207; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vLLv0/Ap7bAARgjEGssusPNIg5UfbfNBpazx7erFn7E=;
 b=C/ioY+afQ/JwUhklX7rD1N29GIyVJm+TCK5f9GPdtblobVGBSg09GmKd9+2idgRzy9
 vk8I0Mfso2sopDfXnodormBFEmuUSslu1wWddfj/kJAlpUHPZviQYEWrd3k9oqp443NG
 FqDXUFq1Hg1bLaCgQQRTNOGQ7NDx7nGe4N8Od5YES4J8yshNa37Afj51j34vGadAy5Ko
 0M08esCiogI4AAZXBHtTj95rqGFVlcHJNKhOw74FJLlGbcarf3WVtq+idh5Niz125L75
 Hn8RJC0fFz9nsSHESpy51T+CH/PxOYWbk+/RZmK6+w50SlEmc4bR2fwmcKTPOA/EsonN
 L78g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613407; x=1799218207;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vLLv0/Ap7bAARgjEGssusPNIg5UfbfNBpazx7erFn7E=;
 b=TwplrRGXKVpp2HssmQoW+VdK68IElA9yJDkQ2+zWXXLfLQD/EI/KTRNSe2bIGVItH6
 eBHyGE1XM9Y3Pf5sM/sjuuUC64p7cTKRR80Tks+saZLafGGa8rXzODo2z8pd68Hik2ks
 /WkpT+t4AAuyOk3j5bZZ19t1mG4GOBAl638HUQv+h+dh/EnF6QMekNc09r4rA32xR5Vr
 Cszn+absBrJB2Z6u1+y5uiJ5HoniT2qbyhXJvUFKwS9MkHQFxVHA81fVV+ONTBybud16
 /BYO/o9uJivCMLeetdFZntcHYsrYl4C4OCDsyh8s8Hg3+HSZkehdIFgYHQZJeeYh6no0
 kpDA==
X-Gm-Message-State: AB4q+uEVYYhsxNemsiuMF6jmRLdJZ2wT2Kie0isi00t5KFGFJn4cGsI/
 YIhhD3xaFH1VjFtvl6w9WWdgyVSIdshzFPsKuwHnxDGMHLnVlwh754+XiZoyS0Aofww=
X-Gm-Gg: AZFdTZd3oif8KBGaVjvawxgHrO86y2OTkFiDUxB/X94EEqhWnLheYFHuaf7gy0G9djQ
 ir3ubvZ/iepY5ELkR8JVk4zH3cspsAc14C9IY5bggVZtAMTu6JsFC0+Z71c1b54HIXVLrh/CqgR
 MXJOmsVuiejdma+cX7MbKLpRaka3lLs9hVTmmUevf7S/TFA+QR+YJXSyfAVYxZm9Wn3ayMkhRJp
 IX7lmpYARp667Mt8biXmIqJTxRDhkq/jzW25gHbJ0SK8u0g6JEn407JavTTZG07qzzl4WKHPKCQ
 NgDm7TA+miDOXtsO1KmjZltpCWne0F+uUr0XOzPcS0L6lMsDPLkWBc1DhQWETWIzHAvivI4klzi
 U1zGfOX913Svgc2f+A4wO/8aiDRYp0sbRxiDpY9BYOEWEIRV9gxr05qxNtKSy+oGJDfxhnbeEfi
 zK3Na8p8939Nr36ZVDdnqrzfkyUDAZBqIQgczSplJWS4qG95f5yPEpPFQ+b9oMwlTyIpLaAZ9iO
 Piv2+1D8F7jKzOIo4uJ06BzbuMCnOECKNCbyjlolajBi5FkTvzNHvePOBLXwWyFLv5lcJtT0BZZ
 7FdC50ybABd961fDtKYrWz2T5dKlIJfBxMYV3K1Tg3gHrg03Nuq0OfnhJPS5UUFOo2cakZgs7lr
 75Kq1WS/zs/GGRBuCWshr68a92prYmA==
X-Received: by 2002:a17:902:e805:b0:2f7:5a9a:f27a with SMTP id
 d9443c01a7336-2f772325f02mr221378545ad.31.1798613407393; 
 Tue, 29 Dec 2026 22:50:07 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.50.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:50:07 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 09/17] hw/scsi/scsi-tape: implement MODE SENSE
Date: Wed, 30 Dec 2026 12:17:46 +0530
Message-ID: <d52924a9a148d7fb7469d9eef4b037dc6e9f30e6.1798611984.git.equinoxisadev@gmail.com>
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

Add MODE SENSE(6) and MODE SENSE(10) returning the DDS-3 block
descriptor, write-protect/buffered-mode header bits, and the disconnect,
data compression (0x0f and 0x11), device configuration (0x10), and
informational exceptions (0x1c) mode pages, plus the
scsi_tape_mode_sense trace event.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c  | 154 +++++++++++++++++++++++++++++++++++++++++++
 hw/scsi/trace-events |   1 +
 2 files changed, 155 insertions(+)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 2ba8561f51..3f9832e144 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -100,6 +100,13 @@ struct SCSITapeState {
     /* A medium is present and the drive is loaded. */
     bool loaded;
 
+    /* Mode parameters that MODE SELECT can change. */
+    uint8_t dev_cfg_flags;      /* device configuration page, byte 8 */
+    uint8_t dev_cfg_eod_flags;  /* device configuration page, byte 10 */
+    uint8_t dev_cfg_sel_comp;   /* device configuration page, byte 14 */
+    bool compression;           /* DCE, data compression pages */
+    bool buffered_mode;         /* BUF, mode parameter header */
+
     char *vendor;
     char *product;
     char *ver;
@@ -991,6 +998,135 @@ static void scsi_tape_erase(SCSITapeReq *r, uint8_t *cdb)
     }
 }
 
+/* Mode pages */
+
+#define TAPE_MODE_PAGE_DISCONNECT               0x02
+#define TAPE_MODE_PAGE_DATA_COMPRESSION         0x0f
+#define TAPE_MODE_PAGE_DEVICE_CONFIG            0x10
+/* The C1537A reports a second data compression page at 0x11. */
+#define TAPE_MODE_PAGE_DATA_COMPRESSION_ALT     0x11
+
+#define TAPE_DENSITY_DDS3               0x25
+#define TAPE_COMPRESSION_DCLZ           0x00000020
+#define TAPE_WRITE_BUFFER_FULL_RATIO    0x50    /* 80 % */
+#define TAPE_READ_BUFFER_EMPTY_RATIO    0x14    /* 20 % */
+#define TAPE_MODE_HDR_BUF               0x10    /* device-specific byte */
+#define TAPE_MODE_HDR_WP                0x80    /* device-specific byte */
+
+static const uint8_t scsi_tape_mode_pages[] = {
+    TAPE_MODE_PAGE_DISCONNECT,
+    TAPE_MODE_PAGE_DATA_COMPRESSION,
+    TAPE_MODE_PAGE_DEVICE_CONFIG,
+    TAPE_MODE_PAGE_DATA_COMPRESSION_ALT,
+    MODE_PAGE_FAULT_FAIL,
+};
+
+/* Build one mode page at @p; returns its length, 0 if not supported. */
+static int scsi_tape_mode_page(SCSITapeState *s, uint8_t page, uint8_t *p)
+{
+    switch (page) {
+    case TAPE_MODE_PAGE_DISCONNECT:
+        memset(p, 0, 16);
+        p[0] = page;
+        p[1] = 14;
+        p[2] = TAPE_WRITE_BUFFER_FULL_RATIO;
+        p[3] = TAPE_READ_BUFFER_EMPTY_RATIO;
+        return 16;
+    case TAPE_MODE_PAGE_DATA_COMPRESSION:
+    case TAPE_MODE_PAGE_DATA_COMPRESSION_ALT:
+        memset(p, 0, 16);
+        p[0] = page;
+        p[1] = 14;
+        p[2] = (s->compression ? 0x80 : 0) | 0x40;  /* DCE, DCC */
+        p[3] = 0x80;                                /* DDE */
+        stl_be_p(&p[4], TAPE_COMPRESSION_DCLZ);     /* compression alg. */
+        return 16;
+    case TAPE_MODE_PAGE_DEVICE_CONFIG:
+        memset(p, 0, 16);
+        p[0] = page;
+        p[1] = 14;
+        p[4] = TAPE_WRITE_BUFFER_FULL_RATIO;
+        p[5] = TAPE_READ_BUFFER_EMPTY_RATIO;
+        stw_be_p(&p[6], 1);                         /* write delay time */
+        p[8] = s->dev_cfg_flags;
+        p[10] = s->dev_cfg_eod_flags;
+        p[14] = s->dev_cfg_sel_comp;
+        return 16;
+    case MODE_PAGE_FAULT_FAIL:
+        /* Informational exceptions control: EWASC, LOGERR, MRIE 5 */
+        memset(p, 0, 12);
+        p[0] = page;
+        p[1] = 10;
+        p[2] = 0x21;
+        p[3] = 0x05;
+        return 12;
+    default:
+        return 0;
+    }
+}
+
+/*
+ * MODE SENSE(6) and (10).  Current values are returned for any page
+ * control value.  Page code 0 returns the header and block descriptor
+ * only.
+ */
+static int scsi_tape_emulate_mode_sense(SCSITapeReq *r, uint8_t *outbuf,
+                                        bool ten)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    uint8_t *cdb = r->req.cmd.buf;
+    bool dbd = cdb[1] & 0x08;
+    uint8_t page = cdb[2] & 0x3f;
+    int len = ten ? 8 : 4;
+    int bd_len = 0;
+    uint8_t dsp;
+    int i, n;
+
+    if (!dbd) {
+        uint8_t *bd = &outbuf[len];
+
+        memset(bd, 0, 8);
+        bd[0] = TAPE_DENSITY_DDS3;
+        bd[5] = s->block_size >> 16;
+        bd[6] = s->block_size >> 8;
+        bd[7] = s->block_size;
+        bd_len = 8;
+        len += 8;
+    }
+
+    if (page == MODE_PAGE_ALLS) {
+        for (i = 0; i < ARRAY_SIZE(scsi_tape_mode_pages); i++) {
+            len += scsi_tape_mode_page(s, scsi_tape_mode_pages[i],
+                                       &outbuf[len]);
+        }
+    } else if (page != 0) {
+        n = scsi_tape_mode_page(s, page, &outbuf[len]);
+        if (!n) {
+            scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+            return -1;
+        }
+        len += n;
+    }
+
+    dsp = (blk_is_writable(s->qdev.conf.blk) ? 0 : TAPE_MODE_HDR_WP) |
+          (s->buffered_mode ? TAPE_MODE_HDR_BUF : 0);
+    if (ten) {
+        stw_be_p(&outbuf[0], len - 2);
+        outbuf[2] = 0;              /* medium type */
+        outbuf[3] = dsp;
+        outbuf[4] = 0;
+        outbuf[5] = 0;
+        stw_be_p(&outbuf[6], bd_len);
+    } else {
+        outbuf[0] = len - 1;
+        outbuf[1] = 0;              /* medium type */
+        outbuf[2] = dsp;
+        outbuf[3] = bd_len;
+    }
+    trace_scsi_tape_mode_sense(s->qdev.id, ten, page, dbd, len);
+    return len;
+}
+
 static int scsi_tape_emulate_inquiry(SCSITapeReq *r, uint8_t *outbuf)
 {
     SCSITapeState *s = SCSI_TAPE(r->req.dev);
@@ -1056,6 +1192,8 @@ static bool scsi_tape_cmd_needs_no_medium(uint8_t opcode)
     switch (opcode) {
     case INQUIRY:
     case REQUEST_SENSE:
+    case MODE_SENSE:
+    case MODE_SENSE_10:
         return true;
     default:
         return false;
@@ -1139,6 +1277,12 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
         scsi_tape_erase(r, buf);
         break;
 
+    case MODE_SENSE:
+    case MODE_SENSE_10:
+        buflen = scsi_tape_emulate_mode_sense(r, outbuf,
+                                              buf[0] == MODE_SENSE_10);
+        break;
+
     default:
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
         break;
@@ -1262,6 +1406,16 @@ static void scsi_tape_realize(SCSIDevice *dev, Error **errp)
     if (s->loaded) {
         scsi_tape_refresh_exact_length(s);
     }
+
+    /*
+     * Power-on mode parameters: REW set; EOD defined 001, EEG and SEW
+     * set; DCLZ selected but compression (DCE) off; buffered mode.
+     */
+    s->dev_cfg_flags = 0x01;
+    s->dev_cfg_eod_flags = 0x38;
+    s->dev_cfg_sel_comp = 0x01;
+    s->compression = false;
+    s->buffered_mode = true;
 }
 
 static const Property scsi_tape_properties[] = {
diff --git a/hw/scsi/trace-events b/hw/scsi/trace-events
index a0451b80a8..ea2d55691c 100644
--- a/hw/scsi/trace-events
+++ b/hw/scsi/trace-events
@@ -420,3 +420,4 @@ scsi_generic_pr_state_preempt(uint64_t key, uint8_t resv_type) "key=0x%" PRIx64
 
 # scsi-tape.c
 scsi_tape_read6(int target, int lun, uint32_t tag, int fixed, int sili, uint32_t xfer, uint32_t delivered, int ili, uint32_t info) "target %d lun %d tag 0x%x fixed %d sili %d xfer %u delivered %u ili %d info 0x%x"
+scsi_tape_mode_sense(int target, int ten, int page, int dbd, int len) "target %d MODE SENSE ten %d page 0x%02x dbd %d len %d"
-- 
2.56.1


