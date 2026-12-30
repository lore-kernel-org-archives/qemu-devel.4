Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56B6606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFWfqh3+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVe-0001Cp-FY; Wed, 30 Dec 2026 01:50:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVZ-00016v-T9
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:01 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVM-0006OI-Rv
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:49:56 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f717c964faso55523245ad.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613385; x=1799218185; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=poTdCt4Jhtu4/6X1nuLCq/RLU4ED8Vok4kTc8BYplwU=;
 b=YFWfqh3+CcUgFxL9HEyeg7Lx5hKo1WLdPWzd7g8xPPZ+l7FUlaP+wWW0FixcrG3MY1
 0e9qfgNPxVlaJEdpp4Vkcy7tzIwFD4KLHueovI6yazw6VoibTpsBhQSHVpgtjDesl5Ko
 AunT0H9tEPopAhnixG1ab10Sd4bulP1Ilhm+4zUC827xlrKO4lXllF+NZ4tpQTqrwgGt
 MAQchNMqgUo1LvwEQOz6r/Oe26iNALs97PIBPGdsqHQLn940gabEAvZzpr6SXaahbAKe
 DLRzhhSKKuux9aMiHl9WnuS6OXZtpYtaLcckvEAQwIo09o2Rfzzk/DUhOyukK/tL4nua
 yuBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613385; x=1799218185;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=poTdCt4Jhtu4/6X1nuLCq/RLU4ED8Vok4kTc8BYplwU=;
 b=AoaIA6C9lVsmxe6Fk5CUojaIKOLBf9BghvouW05Z8QhNDWd3AS3xlssbIfytDhBDDi
 eayeLUmKqBA7bIx+KovGS0UKTnUtBCDeeCPY3DLfwOTHeSsPZnvCpZoaRnh5gxkEwFW4
 JhUq10EZdugvgkputcWkmXbENW346gxmW0f/L7ag/kj2rzfQUG8/6Ohe2KN2D3JNzDvw
 1JnjvoXdINrXcWzyUPiK0b2VsKE+ZjdbFiFGbYC3FIeW74yydgqMN4eIjPFC++6AenfE
 eBThQhZQLEv6QePVlV+Aoz8V2ukurKJc1KTBSaod0E57jxkgZd6TLpi/pHjfgQQpcX+G
 yQPQ==
X-Gm-Message-State: AB4q+uEg+9XgiSdsWUPqc+LH5Q9f0NNXyEoUmtGFbhJrCieCscGnWqVA
 TrpUgY8jQGqWdtG9fmW5xLYlUsHql7DAdr9aaq9xgjwDNSGTlsNDKo25nGcmWBHXeeY=
X-Gm-Gg: AZFdTZfL4Sg776umNqh3JKbDoyANnsskpMH59C4p3cevPDAMKhF9Di6IYXatDDs1I0D
 XlIIFHbY7JpKxNjU7PAOjc99+vwScigNhJoF72t4hio3NXGVM9u2gojJI2rvAdBLd1F2YaSqo9s
 J4AEQMajQztfKNlrEIsQNcyPd8Xw5K+YZ/aQEG30Wv2LQ/gLX81FOwCCre+ou7MuGNDhxx3+74V
 f042zxBha3cV7MydN/nykPQi0KBTxeN6eampFnBnsRvhC/YzXOD26Wa91P09BWh0YaWHd9DLwM9
 h+XJwt7SwZE0jNpE10nqRO8VtTrt0vtCM8L5TPzUFNEPoP3O4dqk3+Q9v0ekNCWlz8+/3d94URc
 ueEL4ayqjRYqFz676ZYZISYFouvu0HJxKK9kRftkBnO/8nxvlXisKCzp6KlWTp30N0LB/c5emr2
 xtoZflhMHU0wRkOF5mzUYrBo/xPPLs/bGw5M0gcGvx+qRuToen2t4Xn9RxJRpbEX5gHGWiNEXkt
 fAKKgP/5HfWvOI2CDLlbJBezQl7uPrymx2zF8FN01PdKF6zwQm/Z+Hz8Rcq3hzQNXcWXE6ZyD6Q
 ZXko37UU14OZ1yy49IoOEwh3Pl4rj1sbj5jiyzvHG1fhPqRXslJRP8Mr1pEMc/ZEtlHnR3KvZhz
 C1lLyG8KF
X-Received: by 2002:a17:902:ecce:b0:2f7:13f7:52a6 with SMTP id
 d9443c01a7336-2f772360ac4mr213411985ad.44.1798613384955; 
 Tue, 29 Dec 2026 22:49:44 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.49.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:49:44 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 03/17] hw/scsi/scsi-tape: implement SIMH .tap parsing and
 variable-block READ(6)
Date: Wed, 30 Dec 2026 12:17:40 +0530
Message-ID: <d336c013be1da8a29068d75411ad1b65f1adc089.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x632.google.com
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

Add the SIMH .tap record layer, exact host-file length tracking for
raw and qcow2-over-file backends, sense data helpers with deferred
CHECK CONDITION support, and variable-mode READ(6).

Skip erase-gap markers on read, enforce the 2 MiB maximum record
length on both CDB transfer limits and on-tape headers, and add the
eom-at-eod property and scsi_tape_read6 trace event.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c  | 295 ++++++++++++++++++++++++++++++++++++++++++-
 hw/scsi/trace-events |   3 +
 2 files changed, 296 insertions(+), 2 deletions(-)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index b30c3339c9..223a8fa1ad 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -17,17 +17,23 @@
  */
 
 #include "qemu/osdep.h"
+#include <glib/gstdio.h>
 #include "qapi/error.h"
+#include "qemu/bswap.h"
 #include "qemu/cutils.h"
 #include "qemu/module.h"
 #include "qemu/units.h"
 #include "hw/scsi/scsi.h"
 #include "scsi/constants.h"
+#include "block/block-global-state.h"
+#include "block/graph-lock.h"
+#include "block/qapi.h"
 #include "system/block-backend.h"
 #include "hw/block/block.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/core/qdev-properties-system.h"
 #include "qom/object.h"
+#include "trace.h"
 
 #define TYPE_SCSI_TAPE "scsi-tape"
 OBJECT_DECLARE_SIMPLE_TYPE(SCSITapeState, SCSI_TAPE)
@@ -40,6 +46,19 @@ OBJECT_DECLARE_SIMPLE_TYPE(SCSITapeState, SCSI_TAPE)
 /* Largest transfer accepted for non-media commands. */
 #define SCSI_TAPE_MAX_OTHER_XFER        (64 * KiB)
 
+/* Fixed-format sense data bits that scsi_build_sense() leaves clear. */
+#define SENSE_VALID                     0x80    /* byte 0 */
+#define SENSE_FILEMARK                  0x80    /* byte 2 */
+#define SENSE_EOM                       0x40    /* byte 2 */
+#define SENSE_ILI                       0x20    /* byte 2 */
+#define SENSE_INFO_OFFSET               3       /* bytes 3..6 */
+
+/* SIMH .tap markers */
+#define TAP_TAPEMARK                    0x00000000U
+#define TAP_ERASE_GAP                   0xfffffffeU
+#define TAP_END_MEDIUM                  0xffffffffU
+#define TAP_LEN_MASK                    0x0fffffffU
+
 #define SCSI_TAPE_DEFAULT_VENDOR        "HP"
 #define SCSI_TAPE_DEFAULT_PRODUCT       "C1537A"
 #define SCSI_TAPE_DEFAULT_VERSION       "L708"
@@ -53,6 +72,12 @@ struct SCSITapeState {
 
     /* Block length used for fixed-mode transfers ("block-size"). */
     uint32_t block_size;
+    /* Report EOM at every end of data ("eom-at-eod"). */
+    bool eom_at_eod;
+
+    /* Exact host-file byte length for raw and qcow2-over-file backends. */
+    bool has_exact_len;
+    uint64_t exact_len;
 
     /* A medium is present and the drive is loaded. */
     bool loaded;
@@ -66,18 +91,271 @@ typedef struct SCSITapeReq {
     SCSIRequest req;
     uint8_t *buf;
     uint32_t buflen;
+    /*
+     * The command transfers data and then ends in CHECK CONDITION (a read
+     * that stopped at a filemark, end of data or a length mismatch after
+     * returning some bytes).  The sense data is built when the command is
+     * parsed and the status is reported once the data phase is over.
+     */
+    bool deferred_check;
 } SCSITapeReq;
 
+/* .tap record layer */
+
+typedef enum {
+    TAP_REC_DATA,
+    TAP_REC_FILEMARK,
+    TAP_REC_ERASE_GAP,
+    TAP_REC_END_MEDIUM,     /* end-of-medium marker or end of the file */
+    TAP_REC_IOERR,
+} SCSITapeRecKind;
+
+static uint64_t scsi_tape_file_length(SCSITapeState *s)
+{
+    BlockBackend *blk = s->qdev.conf.blk;
+    int64_t len;
+
+    if (!blk || !blk_is_inserted(blk)) {
+        return 0;
+    }
+    if (s->has_exact_len) {
+        return s->exact_len;
+    }
+    len = blk_getlength(blk);
+    return len < 0 ? 0 : (uint64_t)len;
+}
+
+static void scsi_tape_refresh_exact_length(SCSITapeState *s)
+{
+    BlockBackend *blk = s->qdev.conf.blk;
+    BlockDriverState *bs;
+    BlockDeviceInfo *info = NULL;
+    GStatBuf st;
+
+    s->has_exact_len = false;
+    s->exact_len = 0;
+    if (!blk || !blk_is_inserted(blk)) {
+        return;
+    }
+    bs = blk_bs(blk);
+    if (!bs) {
+        return;
+    }
+    bdrv_graph_rdlock_main_loop();
+    info = bdrv_block_device_info(blk, bs, false, NULL);
+    bdrv_graph_rdunlock_main_loop();
+    if (!info) {
+        return;
+    }
+    if (info->drv && strcmp(info->drv, "raw") == 0 && info->file) {
+        if (g_stat(info->file, &st) == 0 && S_ISREG(st.st_mode)) {
+            s->has_exact_len = true;
+            s->exact_len = (uint64_t)st.st_size;
+        }
+    } else if (info->drv && strcmp(info->drv, "qcow2") == 0 &&
+               info->backing_file &&
+               g_stat(info->backing_file, &st) == 0 &&
+               S_ISREG(st.st_mode)) {
+        s->has_exact_len = true;
+        s->exact_len = (uint64_t)st.st_size;
+    }
+    qapi_free_BlockDeviceInfo(info);
+}
+
+/* Look at the record header at s->pos without moving. */
+static SCSITapeRecKind scsi_tape_peek_record(SCSITapeState *s,
+                                             uint32_t *data_len)
+{
+    BlockBackend *blk = s->qdev.conf.blk;
+    uint64_t len = scsi_tape_file_length(s);
+    uint8_t hdr[4];
+    uint32_t raw;
+
+    if (s->pos + 4 > len) {
+        return TAP_REC_END_MEDIUM;
+    }
+    if (blk_pread(blk, s->pos, 4, hdr, 0) < 0) {
+        return TAP_REC_IOERR;
+    }
+    raw = ldl_le_p(hdr);
+
+    switch (raw) {
+    case TAP_TAPEMARK:
+        return TAP_REC_FILEMARK;
+    case TAP_ERASE_GAP:
+        return TAP_REC_ERASE_GAP;
+    case TAP_END_MEDIUM:
+        return TAP_REC_END_MEDIUM;
+    default:
+        *data_len = raw & TAP_LEN_MASK;
+        return TAP_REC_DATA;
+    }
+}
+
+/* Size of a data record on the medium: header, data, pad, trailer. */
+static uint64_t scsi_tape_record_size(uint32_t data_len)
+{
+    return 4 + (uint64_t)data_len + (data_len & 1) + 4;
+}
+
+static void scsi_tape_skip_data(SCSITapeState *s, uint32_t data_len)
+{
+    s->pos += scsi_tape_record_size(data_len);
+}
+
+static void scsi_tape_skip_filemark(SCSITapeState *s)
+{
+    s->pos += 4;
+}
+
+static void scsi_tape_skip_gap(SCSITapeState *s)
+{
+    s->pos += 4;
+}
+
 /* Sense data */
 
+static const SCSISense scsi_tape_sense_filemark = {
+    .key = NO_SENSE, .asc = 0x00, .ascq = 0x01
+};
+
+static const SCSISense scsi_tape_sense_eod = {
+    .key = BLANK_CHECK, .asc = 0x00, .ascq = 0x05
+};
+
+/*
+ * EOM accompanies end of data only at or after early warning (SCSI-2
+ * 10.2.4 and 10.2.12); with "eom-at-eod" it is set every time.
+ */
+static uint8_t scsi_tape_eod_bits(SCSITapeState *s)
+{
+    return s->eom_at_eod ? SENSE_EOM : 0;
+}
+
 static void scsi_tape_check_condition(SCSITapeReq *r, SCSISense sense)
 {
     scsi_req_build_sense(&r->req, sense);
     scsi_req_complete(&r->req, CHECK_CONDITION);
 }
 
+/* Build sense data with FM/EOM/ILI bits and a valid INFORMATION field. */
+static void scsi_tape_build_sense_info(SCSITapeReq *r, SCSISense sense,
+                                       uint8_t bits, uint32_t information)
+{
+    scsi_req_build_sense(&r->req, sense);
+    r->req.sense[0] |= SENSE_VALID;
+    r->req.sense[2] |= bits;
+    stl_be_p(&r->req.sense[SENSE_INFO_OFFSET], information);
+}
+
+static void scsi_tape_check_condition_info(SCSITapeReq *r, SCSISense sense,
+                                           uint8_t bits, uint32_t information)
+{
+    scsi_tape_build_sense_info(r, sense, bits, information);
+    scsi_req_complete(&r->req, CHECK_CONDITION);
+}
+
+/* As above, but report the status after the data phase. */
+static void scsi_tape_defer_check_condition_info(SCSITapeReq *r,
+                                                 SCSISense sense,
+                                                 uint8_t bits,
+                                                 uint32_t information)
+{
+    scsi_tape_build_sense_info(r, sense, bits, information);
+    r->deferred_check = true;
+}
+
 /* Commands */
 
+/* Variable-mode READ(6): one record per command. */
+static int scsi_tape_read6_variable(SCSITapeReq *r, uint32_t xfer, bool sili)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    SCSITapeRecKind kind;
+    uint32_t len = 0;
+    uint32_t n;
+    bool over, under, ili = false;
+    int32_t information = 0;
+
+    /* Erase gaps are neither data blocks nor tape marks (SCSI-2 10.1.4). */
+    while ((kind = scsi_tape_peek_record(s, &len)) == TAP_REC_ERASE_GAP) {
+        scsi_tape_skip_gap(s);
+    }
+
+    switch (kind) {
+    case TAP_REC_DATA:
+        break;
+    case TAP_REC_FILEMARK:
+        scsi_tape_skip_filemark(s);
+        scsi_tape_check_condition_info(r, scsi_tape_sense_filemark,
+                                       SENSE_FILEMARK, xfer);
+        return 0;
+    case TAP_REC_ERASE_GAP:
+        g_assert_not_reached();
+    case TAP_REC_END_MEDIUM:
+        scsi_tape_check_condition_info(r, scsi_tape_sense_eod,
+                                       scsi_tape_eod_bits(s), xfer);
+        return 0;
+    case TAP_REC_IOERR:
+    default:
+        scsi_tape_check_condition(r, SENSE_CODE(IO_ERROR));
+        return 0;
+    }
+
+    if (len > SCSI_TAPE_MAX_BLOCK_LEN) {
+        scsi_tape_check_condition(r, SENSE_CODE(READ_ERROR));
+        return 0;
+    }
+
+    n = MIN(len, xfer);
+    if (n && blk_pread(s->qdev.conf.blk, s->pos + 4, n, r->buf, 0) < 0) {
+        scsi_tape_check_condition(r, SENSE_CODE(IO_ERROR));
+        return 0;
+    }
+    scsi_tape_skip_data(s, len);
+    r->buflen = n;
+
+    /*
+     * Incorrect length: with SILI clear, a record shorter or longer than
+     * requested is reported.  With SILI set, only an overlength record is,
+     * and only when the block descriptor reports a non-zero block length.
+     * INFORMATION is the requested length minus the record length.
+     */
+    over = len > xfer;
+    under = len < xfer;
+    if ((!sili && (over || under)) || (sili && over && s->block_size != 0)) {
+        ili = true;
+        information = (int32_t)xfer - (int32_t)len;
+        if (n > 0) {
+            scsi_tape_defer_check_condition_info(r, SENSE_CODE(NO_SENSE),
+                                                 SENSE_ILI, information);
+        } else {
+            scsi_tape_check_condition_info(r, SENSE_CODE(NO_SENSE),
+                                           SENSE_ILI, information);
+        }
+    }
+    trace_scsi_tape_read6(s->qdev.id, r->req.lun, r->req.tag, 0, sili,
+                          xfer, n, ili, information);
+    return n;
+}
+
+static int scsi_tape_read6(SCSITapeReq *r, uint8_t *cdb)
+{
+    bool fixed = cdb[1] & 0x01;
+    bool sili = cdb[1] & 0x02;
+    uint32_t xfer = r->req.cmd.xfer;
+
+    if (fixed) {
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+        return 0;
+    }
+    if (xfer == 0) {
+        /* Not an error; nothing is transferred and the tape does not move */
+        return 0;
+    }
+    return scsi_tape_read6_variable(r, xfer, sili);
+}
+
 static int scsi_tape_emulate_inquiry(SCSITapeReq *r, uint8_t *outbuf)
 {
     SCSITapeState *s = SCSI_TAPE(r->req.dev);
@@ -125,7 +403,12 @@ static int scsi_tape_emulate_read_block_limits(uint8_t *outbuf)
 
 static bool scsi_tape_xfer_refused(const SCSIRequest *req, const uint8_t *buf)
 {
-    return req->cmd.xfer > SCSI_TAPE_MAX_OTHER_XFER;
+    switch (buf[0]) {
+    case READ_6:
+        return req->cmd.xfer > SCSI_TAPE_MAX_BLOCK_LEN;
+    default:
+        return req->cmd.xfer > SCSI_TAPE_MAX_OTHER_XFER;
+    }
 }
 
 /* Commands that are answered whether or not a medium is loaded. */
@@ -181,6 +464,10 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
         buflen = scsi_tape_emulate_read_block_limits(outbuf);
         break;
 
+    case READ_6:
+        buflen = scsi_tape_read6(r, buf);
+        break;
+
     default:
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
         break;
@@ -209,7 +496,7 @@ static void scsi_tape_read_data(SCSIRequest *req)
         scsi_req_data(req, n);
         return;
     }
-    scsi_req_complete(req, GOOD);
+    scsi_req_complete(req, r->deferred_check ? CHECK_CONDITION : GOOD);
 }
 
 static uint8_t *scsi_tape_get_buf(SCSIRequest *req)
@@ -272,6 +559,9 @@ static void scsi_tape_realize(SCSIDevice *dev, Error **errp)
     s->qdev.blocksize = s->block_size;
     s->pos = 0;
     s->loaded = blk_is_inserted(s->qdev.conf.blk);
+    if (s->loaded) {
+        scsi_tape_refresh_exact_length(s);
+    }
 }
 
 static const Property scsi_tape_properties[] = {
@@ -281,6 +571,7 @@ static const Property scsi_tape_properties[] = {
     DEFINE_PROP_STRING("vendor", SCSITapeState, vendor),
     DEFINE_PROP_STRING("product", SCSITapeState, product),
     DEFINE_PROP_STRING("ver", SCSITapeState, ver),
+    DEFINE_PROP_BOOL("eom-at-eod", SCSITapeState, eom_at_eod, false),
 };
 
 static void scsi_tape_class_init(ObjectClass *klass, const void *data)
diff --git a/hw/scsi/trace-events b/hw/scsi/trace-events
index 9a46327707..a0451b80a8 100644
--- a/hw/scsi/trace-events
+++ b/hw/scsi/trace-events
@@ -417,3 +417,6 @@ scsi_generic_ioctl_sgio_command(uint8_t cmd, uint32_t timeout) "generic ioctl sg
 scsi_generic_ioctl_sgio_done(uint8_t cmd, int ret, uint8_t status, uint8_t host_status) "generic ioctl sgio: cmd=0x%x ret=%d status=0x%x host_status=0x%x"
 scsi_generic_persistent_reserve_out_reply(uint8_t service_action, uint8_t resv_type, uint64_t old_key, uint64_t new_key) "persistent reserve out reply service_action=%u resv_type=%u old_key=0x%" PRIx64 " new_key=0x%" PRIx64
 scsi_generic_pr_state_preempt(uint64_t key, uint8_t resv_type) "key=0x%" PRIx64 " resv_type=%u"
+
+# scsi-tape.c
+scsi_tape_read6(int target, int lun, uint32_t tag, int fixed, int sili, uint32_t xfer, uint32_t delivered, int ili, uint32_t info) "target %d lun %d tag 0x%x fixed %d sili %d xfer %u delivered %u ili %d info 0x%x"
-- 
2.56.1


