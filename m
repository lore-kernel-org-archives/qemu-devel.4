Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9BE606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bACjXh+R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinW3-00020T-O5; Wed, 30 Dec 2026 01:50:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinW2-0001qH-7O
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:30 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVz-0002wH-NL
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:29 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f74b3a1c2bso47689015ad.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613426; x=1799218226; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iIIgxLKyu0DTCECHiptNrNV3SSmPBjfN3pHvZ+sABC4=;
 b=bACjXh+R+fGOwAmJIrnnNMN8VApydfEJtINzo6kvLCkIg+Al98vvbwCxl4/ZRv4RTB
 U2YKfCT79xaNvCh0SsC2UmT4LsuBj5cN4W9z95qMZlUYLA1QwtPU4jg9YeWuwEfnM5Gb
 H79G4d+GVcCLgKzeRCS7wM2tNqfsOkcXip9+Q2rjxV1kefvWHyCtWdA1M/aOVXnWdHCV
 h/AQHyVMXb3Knf4FEQgFoC/4F6jPtygqYS7Z1tvcf80oh9m3OxOkPAoeBlmyRxki2yJJ
 5XM1sawj10p5W+/WRTcZsf/Siirelf5w2K39SO79NhrnMdlBLaWySPGQK6lu2xUcSGax
 qg8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613426; x=1799218226;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iIIgxLKyu0DTCECHiptNrNV3SSmPBjfN3pHvZ+sABC4=;
 b=OXbSd0q0hshHnxhSp1nTOuRzH8gVweglLa03rY9dbPXQQrAd7C3XdxNA3mrEcw/oLV
 KRyU6MyOknqSgGUbQ2BVpAJ2+Ch3qQFxWLxjNhQA98o0GKVpp7uOaac4Nd0RktWIaJyh
 Rab2F2yrQLFHy8THSEKVMMXPfJQIFJ0Hx6ctKqFcL+G1yzDCFc+ddBdHoYLKF+9oIta9
 IRaD69lUu2M0zBA3fBFqHdxBmuDZYcFNrYdBnoY+myf0nEG/o0G5I6aEdXJwPDRiYG99
 ccGXPLaTK/ky6bf9mAhp/6zSwkJslXR/cfBhRxF8lndFGmMRMFnApCNOs6p7ErYnGk5V
 DIiQ==
X-Gm-Message-State: AB4q+uHP88v9AOnexUQBfvvK+xl0rY09d0OTmgla/Q+ZaD/ouwzQJto2
 DjUNN83cyIIp6Y4hnnLs2+Ns4SQelJkJd8AMNA14gWL1OH9xJR9kTmzDx2Eiukqww24=
X-Gm-Gg: AZFdTZfZbzzxyv3Np3oLb+OMO0ORHznCBohNu7Q+pqEZuaIwlgG+Z2IL9b3CaGTj1wi
 TYF44v8PYl/+uoYSu5ZCBGSe4nJLsCXxPS7N1r67vNaa1C3lyNiXw6RNGjsOq//s37Bw1zzA4dC
 d9WrHr000TfvY5/snWxAZcU5mlndk+l7LRofgc15gq6f9duRUxtaN73ggGLUGel/6tBHmh6vvM3
 EeQIOy8kp81kpbxVikxqsFbHWKwrPOaHLWV1NLzS2bju3vVdORFkoZzmquoxtq7aQKiVZN9J9bD
 va6Rz0YKUwa5Gt468HgIWYxRVIMhr9ioMe0MMSc0I55ukNGatK4Nz2J6Jj1gijJTs3XdQE9wG8C
 1MFk+Pli6LdF1WOY7qSTrBXGTFV8ujaWH29nEyzpwf+5GjTvbTJ48GEt3ykaWknviJUdGULz7LC
 dwhXD+jOzP4pLGnDN2yijlTI6/URW7G6+QBupBdFFJafxpoy5pQfEMcMKNqj6qtjRdCipjFwdR8
 bClHfq0SXQaKuDFj0U2PR6YWjLU8mHW2uYIEI0EvGlsy225COEhoj4+xu80xZHKX+HGJqAj9UOX
 U8IGesCh0+FBTRIgvm+SIT1opTwcgFtIhRpEa09GsVPW81XT1MtQ+N86rd8768HjtLHON1wObqF
 iYRPKSVnR
X-Received: by 2002:a17:902:cec9:b0:2f7:66ef:ed60 with SMTP id
 d9443c01a7336-2f772328203mr229690525ad.38.1798613426011; 
 Tue, 29 Dec 2026 22:50:26 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.50.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:50:25 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 14/17] hw/scsi/scsi-tape: implement VMState migration support
Date: Wed, 30 Dec 2026 12:17:51 +0530
Message-ID: <7895abd4575d749285dd9b24c138a6d8cf821f7b.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x629.google.com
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

Add VMStateDescription for scsi-tape covering logical/byte tape
position, intra-record consumption, medium/prevent/hold state, mode
parameters, LOG SENSE byte counters, and an optional exact-len
subsection.  Defer block-graph reconciliation after coroutine-context
incoming load via a guarded BH cleaned up on unrealize.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c | 157 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 157 insertions(+)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 4632956113..f0ce1f4a99 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -21,7 +21,9 @@
 #include "qapi/error.h"
 #include "qemu/bitops.h"
 #include "qemu/bswap.h"
+#include "qemu/coroutine.h"
 #include "qemu/cutils.h"
+#include "qemu/main-loop.h"
 #include "qemu/module.h"
 #include "qemu/units.h"
 #include "hw/scsi/scsi.h"
@@ -33,6 +35,7 @@
 #include "hw/block/block.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/core/qdev-properties-system.h"
+#include "migration/vmstate.h"
 #include "qom/object.h"
 #include "trace.h"
 
@@ -104,6 +107,12 @@ struct SCSITapeState {
     bool has_exact_len;
     uint64_t exact_len;
 
+    /* Deferred block-graph reconciliation after incoming coroutine load. */
+    QEMUBH *post_load_bh;
+    bool post_load_pending;
+    bool post_load_has_exact_len;
+    uint64_t post_load_exact_len;
+
     /* A medium is present and the drive is loaded. */
     bool loaded;
     /* PREVENT ALLOW MEDIUM REMOVAL state. */
@@ -1585,6 +1594,8 @@ static bool scsi_tape_cmd_ends_unload_hold(uint8_t opcode)
     }
 }
 
+static void scsi_tape_post_load_bh(void *opaque);
+
 static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
 {
     SCSITapeReq *r = DO_UPCAST(SCSITapeReq, req, req);
@@ -1592,6 +1603,10 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
     uint8_t *outbuf;
     int buflen = 0;
 
+    if (unlikely(s->post_load_pending && !qemu_in_coroutine())) {
+        scsi_tape_post_load_bh(s);
+    }
+
     if (scsi_tape_xfer_refused(req, buf)) {
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
         return 0;
@@ -1860,10 +1875,26 @@ static void scsi_tape_realize(SCSIDevice *dev, Error **errp)
     s->compression = false;
     s->buffered_mode = true;
 
+    s->post_load_bh = aio_bh_new_guarded(qemu_get_aio_context(),
+                                         scsi_tape_post_load_bh, s,
+                                         &DEVICE(dev)->mem_reentrancy_guard);
+    s->post_load_pending = false;
+
     /* Last, so that is_tray_open never sees a half-initialized device. */
     blk_set_dev_ops(s->qdev.conf.blk, &scsi_tape_block_ops, s);
 }
 
+static void scsi_tape_unrealize(SCSIDevice *dev)
+{
+    SCSITapeState *s = SCSI_TAPE(dev);
+
+    if (s->post_load_bh) {
+        qemu_bh_delete(s->post_load_bh);
+        s->post_load_bh = NULL;
+    }
+    s->post_load_pending = false;
+}
+
 /*
  * Reset (including a SCSI bus reset from the HBA): a loaded tape goes
  * back to BOP, the prevent state is cleared and the next command gets
@@ -1883,6 +1914,130 @@ static void scsi_tape_reset(DeviceState *dev)
     s->unload_hold = false;
 }
 
+static void scsi_tape_finish_post_load(SCSITapeState *s,
+                                       bool mig_has_exact_len,
+                                       uint64_t mig_exact_len)
+{
+    assert(!qemu_in_coroutine());
+
+    if (s->loaded &&
+        (!s->qdev.conf.blk || !blk_is_inserted(s->qdev.conf.blk))) {
+        s->loaded = false;
+    }
+
+    if (s->loaded) {
+        scsi_tape_note_mount(s);
+        scsi_tape_refresh_exact_length(s);
+        if (mig_has_exact_len) {
+            s->has_exact_len = true;
+            s->exact_len = mig_exact_len;
+        }
+        if (s->has_exact_len && s->pos > s->exact_len) {
+            s->exact_len = s->pos;
+        }
+    } else {
+        s->can_resize = false;
+        s->has_exact_len = false;
+        s->exact_len = 0;
+    }
+}
+
+static void scsi_tape_post_load_bh(void *opaque)
+{
+    SCSITapeState *s = opaque;
+    bool mig_has_exact_len;
+    uint64_t mig_exact_len;
+
+    if (!s->post_load_pending) {
+        return;
+    }
+    mig_has_exact_len = s->post_load_has_exact_len;
+    mig_exact_len = s->post_load_exact_len;
+    s->post_load_pending = false;
+
+    scsi_tape_finish_post_load(s, mig_has_exact_len, mig_exact_len);
+}
+
+static int scsi_tape_pre_load(void *opaque)
+{
+    SCSITapeState *s = opaque;
+
+    s->has_exact_len = false;
+    s->exact_len = 0;
+    s->post_load_pending = false;
+    return 0;
+}
+
+static int scsi_tape_post_load(void *opaque, int version_id)
+{
+    SCSITapeState *s = opaque;
+    bool mig_has_exact_len = s->has_exact_len;
+    uint64_t mig_exact_len = s->exact_len;
+
+    s->qdev.blocksize = s->block_size;
+
+    if (!qemu_in_coroutine()) {
+        s->post_load_pending = false;
+        scsi_tape_finish_post_load(s, mig_has_exact_len, mig_exact_len);
+        return 0;
+    }
+
+    s->post_load_pending = true;
+    s->post_load_has_exact_len = mig_has_exact_len;
+    s->post_load_exact_len = mig_exact_len;
+    qemu_bh_schedule(s->post_load_bh);
+    return 0;
+}
+
+static bool scsi_tape_exact_len_needed(void *opaque)
+{
+    SCSITapeState *s = opaque;
+
+    return s->has_exact_len;
+}
+
+static const VMStateDescription vmstate_scsi_tape_exact_len = {
+    .name = "scsi-tape/exact-len",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .needed = scsi_tape_exact_len_needed,
+    .fields = (const VMStateField[]) {
+        VMSTATE_BOOL(has_exact_len, SCSITapeState),
+        VMSTATE_UINT64(exact_len, SCSITapeState),
+        VMSTATE_END_OF_LIST()
+    },
+};
+
+static const VMStateDescription vmstate_scsi_tape = {
+    .name = "scsi-tape",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .pre_load = scsi_tape_pre_load,
+    .post_load = scsi_tape_post_load,
+    .fields = (const VMStateField[]) {
+        VMSTATE_SCSI_DEVICE(qdev, SCSITapeState),
+        VMSTATE_UINT64(pos, SCSITapeState),
+        VMSTATE_UINT32(rec_consumed, SCSITapeState),
+        VMSTATE_UINT64(lobj, SCSITapeState),
+        VMSTATE_BOOL(loaded, SCSITapeState),
+        VMSTATE_BOOL(removal_prevented, SCSITapeState),
+        VMSTATE_BOOL(unload_hold, SCSITapeState),
+        VMSTATE_UINT32(block_size, SCSITapeState),
+        VMSTATE_UINT8(dev_cfg_flags, SCSITapeState),
+        VMSTATE_UINT8(dev_cfg_eod_flags, SCSITapeState),
+        VMSTATE_UINT8(dev_cfg_sel_comp, SCSITapeState),
+        VMSTATE_BOOL(compression, SCSITapeState),
+        VMSTATE_BOOL(buffered_mode, SCSITapeState),
+        VMSTATE_UINT64(bytes_read, SCSITapeState),
+        VMSTATE_UINT64(bytes_written, SCSITapeState),
+        VMSTATE_END_OF_LIST()
+    },
+    .subsections = (const VMStateDescription * const []) {
+        &vmstate_scsi_tape_exact_len,
+        NULL
+    },
+};
+
 static const Property scsi_tape_properties[] = {
     DEFINE_PROP_DRIVE("drive", SCSITapeState, qdev.conf.blk),
     DEFINE_PROP_UINT32("block-size", SCSITapeState, block_size,
@@ -1903,9 +2058,11 @@ static void scsi_tape_class_init(ObjectClass *klass, const void *data)
     SCSIDeviceClass *sc = SCSI_DEVICE_CLASS(klass);
 
     sc->realize = scsi_tape_realize;
+    sc->unrealize = scsi_tape_unrealize;
     sc->alloc_req = scsi_tape_new_request;
     dc->desc = "virtual SCSI tape drive (SIMH .tap image)";
     device_class_set_props(dc, scsi_tape_properties);
+    dc->vmsd = &vmstate_scsi_tape;
     device_class_set_legacy_reset(dc, scsi_tape_reset);
 }
 
-- 
2.56.1


