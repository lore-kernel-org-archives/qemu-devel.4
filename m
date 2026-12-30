Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4E8606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpVtNlWf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVc-0001Aa-MP; Wed, 30 Dec 2026 01:50:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVW-00016O-D3
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:49:59 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVH-0005nq-1J
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:49:51 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so36745515ad.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613381; x=1799218181; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UTKaGmkiwL7BBtlLFBVQtEDkKFCPMQH5J7sGyIiDo84=;
 b=cpVtNlWfHGggwt7uSIblVBSD+WXD+2QBq2gziIfpya7JBmpF2+vO0Gn1NlwuyJ2BV+
 Iv9fmIelkCiPtzO9HGRlXblQ/IhBl9zlm1lBJpzVW46bX7bxhKjfLz237iw+dV1BXqZK
 PueIO/rejrWTPiN4E/nfpNtS/GCKHeNrEnKYfIDaAPDJFYSqH2X5kRBAYbw3/R7g4mw6
 MMPLh5hWLYdMyPHHnwl++v3qb7Asyi38s5hVS8bijMRhs9jIsUw8CX7y4niDb+jWR8Ot
 YNIR1B5mDbeSBPc3dRaqb+k61ubSWNu70k1ROtAbcfzU/VVYFBt61HTMUrXFIlNkdlT3
 CcGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613381; x=1799218181;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UTKaGmkiwL7BBtlLFBVQtEDkKFCPMQH5J7sGyIiDo84=;
 b=14lyVrVOxQ4mqNGNtvFP8NIMHu5ovKO+VmjkJVUB8HSNLFUL3Tf+lAitsj7ub8Wikt
 46ojuZ9r7KNC0SGaoJpeHWJ91FTxrX5c/DpyvykdoQKcC72L3MCGlWHH/tpfdTXUO26K
 SQjbyK54BU11Nn3bafghBI2sBH4H58PILn6KwDw/AkLO19xaZav4oWgoVW7hTqGOe+oD
 cpwFUmGPjSYWH7muBXvfaKWH8g1y2tf0g6PMqwsAth9u0HYUijrDiRXtfF3ss35UMhEj
 Fc/R56Aii+W4yNmAuobrqkzhYicnSVYut4nfQ7zb3G2t9xCBzGzvuMqnnjqN2L8a82w1
 V2bA==
X-Gm-Message-State: AB4q+uGK9xeGAAgJgS83RkCFsllMYuWB4DqCLhtU0zde8uCoDR5aZbi3
 VG7zHDWihsHb5uDJsea8J9/UYn6DzGmLmKLSxvNkobcXLX3J++KlAr1MJOAPBvlN5KQ=
X-Gm-Gg: AZFdTZeNgv+7SponsguCFScWT9Vbxf+UbtBKH8F1Ku9GbJcJ5t8I9uAosEvNquzprOU
 G+LfbXaoMIRNoL5skrhOQa8w3DQwySXiRJTi8X+c+Wz9GPqpZ/eT48jjGJp7rd5XSQabS8PLyHk
 QnIbuNwYP3ctAAqJwfWw+/eIJunTuaVlCAI8xXbyVLn09Pdw/8CT1yfGReEKFTPX2AqjU1kISQX
 UUzSYO7yzfdTU1VKnBDHAsn0r7y8Ica2xnia0FB3WtWeoEpWSES9w6caUTxpn/TnjkMccvbU6fr
 DABtbzgNm1+1Hhwp2wWiDrmxTKRJvPu3Smd3xrvnhNNRaiUCo4DHBN4xs8MSrwHkh/QjKRKPDRp
 BKgfqonbtAABtFIclgmcswP0gi5SWfn+iweL+S4itgPNiKpJYrM3/I3D/XKLpLimHPF4+Rm2lPw
 TDRHlksRQpQY83T1MkJhn+TqlUlZUVooXgZBW/mx9nKUhwjVtfvOjUV66yZTlz39wcxU8M5zIZC
 YNpgOBpWSn7iHq2S2ra1Xp/Pg1yG08/mIq6X7YAU1HpKYbZO4ARbpBVm//6gRXReW2UwxCHf0oX
 bWfoHAV26jv8GKrXOOm+jUa6W5VhVUzNYsjFNHyAf8g2XvsKXtaUhWHHEz9vN162foih688lVwJ
 WvabmTL1o
X-Received: by 2002:a17:902:d4c4:b0:2f7:6ab3:1716 with SMTP id
 d9443c01a7336-2f7723d8448mr217953545ad.55.1798613381256; 
 Tue, 29 Dec 2026 22:49:41 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.49.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:49:41 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 02/17] hw/scsi: add scsi-tape device skeleton and basic
 commands
Date: Wed, 30 Dec 2026 12:17:39 +0530
Message-ID: <41a59ca49166a9cfb248aa8fa863cef6d5918539.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x62e.google.com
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

Add the scsi-tape device registration (CONFIG_SCSI_TAPE), request
infrastructure, transfer-length validation, and non-motion commands:
TEST UNIT READY, INQUIRY (standard and VPD page 0x00), REQUEST SENSE,
and READ BLOCK LIMITS (advertising a 2 MiB maximum block length and
1-byte minimum).

Report exact response lengths in r->buflen and cap non-media transfer
allocations at 64 KiB before allocating the request buffer.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/Kconfig     |   5 +
 hw/scsi/meson.build |   1 +
 hw/scsi/scsi-tape.c | 309 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 315 insertions(+)
 create mode 100644 hw/scsi/scsi-tape.c

diff --git a/hw/scsi/Kconfig b/hw/scsi/Kconfig
index 5743ee9b4d..06e7cab178 100644
--- a/hw/scsi/Kconfig
+++ b/hw/scsi/Kconfig
@@ -1,6 +1,11 @@
 config SCSI
     bool
 
+config SCSI_TAPE
+    bool
+    default y
+    depends on SCSI
+
 config LSI_SCSI_PCI
     bool
     default y if PCI_DEVICES
diff --git a/hw/scsi/meson.build b/hw/scsi/meson.build
index 69fde0cf84..1c62115d8e 100644
--- a/hw/scsi/meson.build
+++ b/hw/scsi/meson.build
@@ -8,6 +8,7 @@ scsi_ss.add(files(
   'scsi-disk.c',
   'scsi-generic.c',
 ))
+scsi_ss.add(when: 'CONFIG_SCSI_TAPE', if_true: files('scsi-tape.c'))
 scsi_ss.add(when: 'CONFIG_ESP', if_true: files('esp.c'))
 scsi_ss.add(when: 'CONFIG_ESP_PCI', if_true: files('esp-pci.c'))
 scsi_ss.add(when: 'CONFIG_LSI_SCSI_PCI', if_true: files('lsi53c895a.c'))
diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
new file mode 100644
index 0000000000..b30c3339c9
--- /dev/null
+++ b/hw/scsi/scsi-tape.c
@@ -0,0 +1,309 @@
+/*
+ * SCSI sequential-access (tape) device emulation
+ *
+ * Copyright (c) 2026 Craig Lalley
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * The medium is a host file in the SIMH ".tap" format: every data record
+ * is a 32-bit little-endian length header, the record bytes, one pad byte
+ * when the length is odd, and a copy of the length header as a trailer.
+ * A filemark is a lone header word of 0x00000000, an erase gap a lone
+ * 0xfffffffe, and 0xffffffff (or the end of the file) is end of medium.
+ *
+ * By default the drive identifies itself as an HP C1537A (DDS-3) with
+ * firmware L708; the "vendor", "product" and "ver" properties override
+ * that.
+ */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "qemu/cutils.h"
+#include "qemu/module.h"
+#include "qemu/units.h"
+#include "hw/scsi/scsi.h"
+#include "scsi/constants.h"
+#include "system/block-backend.h"
+#include "hw/block/block.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/qdev-properties-system.h"
+#include "qom/object.h"
+
+#define TYPE_SCSI_TAPE "scsi-tape"
+OBJECT_DECLARE_SIMPLE_TYPE(SCSITapeState, SCSI_TAPE)
+
+/* 0 is variable-block mode */
+#define SCSI_TAPE_DEFAULT_BLOCK_SIZE    0
+#define SCSI_TAPE_MIN_BUFLEN            256
+/* Largest record advertised by READ BLOCK LIMITS and variable transfers. */
+#define SCSI_TAPE_MAX_BLOCK_LEN         (2 * MiB)
+/* Largest transfer accepted for non-media commands. */
+#define SCSI_TAPE_MAX_OTHER_XFER        (64 * KiB)
+
+#define SCSI_TAPE_DEFAULT_VENDOR        "HP"
+#define SCSI_TAPE_DEFAULT_PRODUCT       "C1537A"
+#define SCSI_TAPE_DEFAULT_VERSION       "L708"
+#define SCSI_TAPE_INQUIRY_LEN           96
+
+struct SCSITapeState {
+    SCSIDevice qdev;
+
+    /* Byte offset in the image of the next record header; 0 is BOP. */
+    uint64_t pos;
+
+    /* Block length used for fixed-mode transfers ("block-size"). */
+    uint32_t block_size;
+
+    /* A medium is present and the drive is loaded. */
+    bool loaded;
+
+    char *vendor;
+    char *product;
+    char *ver;
+};
+
+typedef struct SCSITapeReq {
+    SCSIRequest req;
+    uint8_t *buf;
+    uint32_t buflen;
+} SCSITapeReq;
+
+/* Sense data */
+
+static void scsi_tape_check_condition(SCSITapeReq *r, SCSISense sense)
+{
+    scsi_req_build_sense(&r->req, sense);
+    scsi_req_complete(&r->req, CHECK_CONDITION);
+}
+
+/* Commands */
+
+static int scsi_tape_emulate_inquiry(SCSITapeReq *r, uint8_t *outbuf)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    uint8_t *cdb = r->req.cmd.buf;
+
+    if (cdb[1] & 0x01) {
+        /* EVPD: only the list of supported VPD pages is implemented. */
+        if (cdb[2] != 0x00) {
+            scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+            return -1;
+        }
+        memset(outbuf, 0, 5);
+        outbuf[0] = TYPE_TAPE;
+        outbuf[1] = 0x00;           /* page code */
+        outbuf[3] = 1;              /* page length */
+        outbuf[4] = 0x00;           /* supported pages: 0x00 */
+        return 5;
+    }
+    if (cdb[2] != 0) {
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+        return -1;
+    }
+
+    memset(outbuf, 0, SCSI_TAPE_INQUIRY_LEN);
+    outbuf[0] = TYPE_TAPE;
+    outbuf[1] = 0x80;               /* RMB: removable medium */
+    outbuf[2] = 0x02;               /* SCSI-2 */
+    outbuf[3] = 0x02;               /* response data format */
+    outbuf[4] = SCSI_TAPE_INQUIRY_LEN - 5;
+    strpadcpy((char *)&outbuf[8], 8, s->vendor, ' ');
+    strpadcpy((char *)&outbuf[16], 16, s->product, ' ');
+    memcpy(&outbuf[32], s->ver, MIN(4, strlen(s->ver)));
+    return SCSI_TAPE_INQUIRY_LEN;
+}
+
+static int scsi_tape_emulate_read_block_limits(uint8_t *outbuf)
+{
+    memset(outbuf, 0, 6);
+    outbuf[1] = (SCSI_TAPE_MAX_BLOCK_LEN >> 16) & 0xff;
+    outbuf[2] = (SCSI_TAPE_MAX_BLOCK_LEN >> 8) & 0xff;
+    outbuf[3] = SCSI_TAPE_MAX_BLOCK_LEN & 0xff;
+    outbuf[5] = 1;
+    return 6;
+}
+
+static bool scsi_tape_xfer_refused(const SCSIRequest *req, const uint8_t *buf)
+{
+    return req->cmd.xfer > SCSI_TAPE_MAX_OTHER_XFER;
+}
+
+/* Commands that are answered whether or not a medium is loaded. */
+static bool scsi_tape_cmd_needs_no_medium(uint8_t opcode)
+{
+    switch (opcode) {
+    case INQUIRY:
+    case REQUEST_SENSE:
+        return true;
+    default:
+        return false;
+    }
+}
+
+static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
+{
+    SCSITapeReq *r = DO_UPCAST(SCSITapeReq, req, req);
+    SCSITapeState *s = SCSI_TAPE(req->dev);
+    uint8_t *outbuf;
+    int buflen = 0;
+
+    if (scsi_tape_xfer_refused(req, buf)) {
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+        return 0;
+    }
+
+    if (!r->buf) {
+        r->buflen = MAX(SCSI_TAPE_MIN_BUFLEN, req->cmd.xfer);
+        r->buf = g_malloc0(r->buflen);
+    }
+    outbuf = r->buf;
+
+    if (!s->loaded && !scsi_tape_cmd_needs_no_medium(buf[0])) {
+        scsi_tape_check_condition(r, SENSE_CODE(NO_MEDIUM));
+        return 0;
+    }
+
+    switch (buf[0]) {
+    case TEST_UNIT_READY:
+        break;
+
+    case INQUIRY:
+        buflen = scsi_tape_emulate_inquiry(r, outbuf);
+        break;
+
+    case REQUEST_SENSE:
+        /* Pending sense data is returned by the SCSI bus layer. */
+        buflen = scsi_build_sense_buf(outbuf, r->buflen,
+                                      SENSE_CODE(NO_SENSE), true);
+        break;
+
+    case READ_BLOCK_LIMITS:
+        buflen = scsi_tape_emulate_read_block_limits(outbuf);
+        break;
+
+    default:
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
+        break;
+    }
+
+    /* A CHECK CONDITION above has already completed the request. */
+    if (req->status != -1) {
+        return 0;
+    }
+    if (buflen <= 0) {
+        scsi_req_complete(req, GOOD);
+        return 0;
+    }
+    r->buflen = (uint32_t)buflen;
+    return buflen;
+}
+
+static void scsi_tape_read_data(SCSIRequest *req)
+{
+    SCSITapeReq *r = DO_UPCAST(SCSITapeReq, req, req);
+    uint32_t n = MIN(r->buflen, req->cmd.xfer);
+
+    if (n) {
+        /* The whole reply is handed over in one go; the next call ends it. */
+        r->buflen = 0;
+        scsi_req_data(req, n);
+        return;
+    }
+    scsi_req_complete(req, GOOD);
+}
+
+static uint8_t *scsi_tape_get_buf(SCSIRequest *req)
+{
+    SCSITapeReq *r = DO_UPCAST(SCSITapeReq, req, req);
+
+    return r->buf;
+}
+
+static void scsi_tape_free_request(SCSIRequest *req)
+{
+    SCSITapeReq *r = DO_UPCAST(SCSITapeReq, req, req);
+
+    g_free(r->buf);
+}
+
+static const SCSIReqOps scsi_tape_reqops = {
+    .size         = sizeof(SCSITapeReq),
+    .free_req     = scsi_tape_free_request,
+    .send_command = scsi_tape_send_command,
+    .read_data    = scsi_tape_read_data,
+    .get_buf      = scsi_tape_get_buf,
+};
+
+static SCSIRequest *scsi_tape_new_request(SCSIDevice *d, uint32_t tag,
+                                          uint32_t lun, uint8_t *buf,
+                                          void *hba_private)
+{
+    return scsi_req_alloc(&scsi_tape_reqops, d, tag, lun, hba_private);
+}
+
+static void scsi_tape_realize(SCSIDevice *dev, Error **errp)
+{
+    SCSITapeState *s = SCSI_TAPE(dev);
+    bool read_only;
+
+    if (!s->qdev.conf.blk) {
+        error_setg(errp, "drive property not set");
+        return;
+    }
+
+    read_only = !blk_is_inserted(s->qdev.conf.blk) ||
+                !blk_supports_write_perm(s->qdev.conf.blk);
+    if (!blkconf_apply_backend_options(&s->qdev.conf, read_only, false,
+                                       errp)) {
+        return;
+    }
+
+    if (!s->vendor) {
+        s->vendor = g_strdup(SCSI_TAPE_DEFAULT_VENDOR);
+    }
+    if (!s->product) {
+        s->product = g_strdup(SCSI_TAPE_DEFAULT_PRODUCT);
+    }
+    if (!s->ver) {
+        s->ver = g_strdup(SCSI_TAPE_DEFAULT_VERSION);
+    }
+
+    s->qdev.type = TYPE_TAPE;
+    s->qdev.blocksize = s->block_size;
+    s->pos = 0;
+    s->loaded = blk_is_inserted(s->qdev.conf.blk);
+}
+
+static const Property scsi_tape_properties[] = {
+    DEFINE_PROP_DRIVE("drive", SCSITapeState, qdev.conf.blk),
+    DEFINE_PROP_UINT32("block-size", SCSITapeState, block_size,
+                       SCSI_TAPE_DEFAULT_BLOCK_SIZE),
+    DEFINE_PROP_STRING("vendor", SCSITapeState, vendor),
+    DEFINE_PROP_STRING("product", SCSITapeState, product),
+    DEFINE_PROP_STRING("ver", SCSITapeState, ver),
+};
+
+static void scsi_tape_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    SCSIDeviceClass *sc = SCSI_DEVICE_CLASS(klass);
+
+    sc->realize = scsi_tape_realize;
+    sc->alloc_req = scsi_tape_new_request;
+    dc->desc = "virtual SCSI tape drive (SIMH .tap image)";
+    device_class_set_props(dc, scsi_tape_properties);
+}
+
+static const TypeInfo scsi_tape_info = {
+    .name          = TYPE_SCSI_TAPE,
+    .parent        = TYPE_SCSI_DEVICE,
+    .instance_size = sizeof(SCSITapeState),
+    .class_init    = scsi_tape_class_init,
+};
+
+static void scsi_tape_register_types(void)
+{
+    type_register_static(&scsi_tape_info);
+}
+
+type_init(scsi_tape_register_types)
-- 
2.56.1


