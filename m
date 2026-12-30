Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999C6606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdPyE1Ao
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinW0-0001bi-D4; Wed, 30 Dec 2026 01:50:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVy-0001S4-D1
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:26 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVv-0002Pz-Sh
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:26 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f71743cfafso40679935ad.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613422; x=1799218222; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=43TRaXNH7q0i+40Q2cvZUuyb63wnwIAtDXYdQcK4g98=;
 b=CdPyE1Aob8w0aM2ThwQ4RJetT21bCvzysqP/mPcPC/iAxYYsbZk9XA3Tjizo4/MHGq
 AIYWK4JuFDBLF3U2zsw2k/+HhMgA/MzAL+RsK6h4SVQlukztxeLar0mjuhfq3vyVga+M
 9LTVe3M8YJN8mXzK+dC5QLathCmOViOw7C7eYpO474tLNo4xBOsG0ZGDLF7hqtdG4acF
 ue8DYyQoJ8A+hq43lotLHu9qAfkJ5A+oamfgEF0obfRq90Pc5BAF8/xBdorswb2NdOLJ
 PnYx7U97uECARB82/D8W2giLzKS8rH5acotTxJGCyVY+KZ84wgNt0bsBCTi7dM+Usc46
 IEaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613422; x=1799218222;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=43TRaXNH7q0i+40Q2cvZUuyb63wnwIAtDXYdQcK4g98=;
 b=hqae1vvUMcBsddZZsZjlzu3PhqI/8GD/rLeaLiDtbi50mqmUI93wkpzLKbrEZsrZW/
 gtco2b/OAWo5IJfLFXAtzyEZf1XwjQqhB8iuJk6xanlbCqpZU8UECz0oXtyj1nMd5xwT
 q4TAS7Op9UaeftyxVSHSKhoqcgnYV2FXerNOP86xkfNM84lS7WydfEgADhjo6siLiYC9
 QW/K7g8iOgmknGEz1XEUjS+Ix2BvI3arNlEY0/PCOCG80Qizpd/NFxEM1czqju7HK8lR
 t79ZZmRrj+P5rZya/yy+YDAb/qcwGPOfAj2MlSC39KNfrpmvgM0auYmKIQpniJTNCraR
 HYaQ==
X-Gm-Message-State: AB4q+uHhO2Vns5fBde/rRgiqpTXKzBWzS6saMI0tW4/BzlcNXsVaogAZ
 tC45rCHB0pB1JRuT2Y0JELtRclMx88J3OBEe542ANq1TTjz+RycPkvYPBn+axOqac8w=
X-Gm-Gg: AZFdTZecjY3C2YdYsoKN5KOFIEaSMgSKMU/QWk52kPzoiW/ww/SFxK8ExnHnqWmeWCR
 2AQQze1GJ3hsATQTBeTWCMTBWjOD7T5apz0JLSpo/hz4JxOyFzO/xFsR0LjKBv9NlXlUGKXZdXT
 3GRBEGDtiVAf25fXLEzZ3Qg35xWVBcWyF6jJYPyr4nfEOXYAjXw7xb+X85bh+EH5NrQwZ/XWy0k
 6s3G5FIYJ22zCGMYmJ8cPzEeuMB214XOHD2zTrazpg2JgG0o33/FLwL9WIbCOfXjEC1rzexzTpv
 6p8M79UB9JGr0of4brDo6PdhydySP/+GsEvTG0xOfhYTNYlnYa+kk6j4xtyAMLefH7PYCwqGrzk
 GHGvFxSWOhrZgYtoPxiGlDlBLRuik+IVMliqhf/SfRqDIAhompzZR8hD0dzXzvwu945YzJ8Z3F1
 +i8QusRM04bWxk6uko0gcPOl/k1f59dbEMjBpZBxzaKU3ragvs27swOGhI7sQbYrO2AJ20N7wTp
 xZmNl/UKZ2z6dwS/eqBGso7fCsbHdRFmhsNnl3puk2JVA1VlmApuhwGV+GxIm85GgwyLbxq1/71
 Io3vPTpDEIqyGbAiTDo742AE42M+hdsQ3armpGkmpnCzuMQkkDVSe9SdLx+DaXPmuKAJiesXUTi
 jov2hJ9qA
X-Received: by 2002:a17:902:ecc3:b0:2f8:4358:c833 with SMTP id
 d9443c01a7336-2f84358cae4mr43536535ad.0.1798613422230; 
 Tue, 29 Dec 2026 22:50:22 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.50.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:50:21 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 13/17] hw/scsi/scsi-tape: implement removable medium,
 LOAD/UNLOAD and PREVENT/ALLOW
Date: Wed, 30 Dec 2026 12:17:50 +0530
Message-ID: <cecafeb182405a1a9631c794175c35d6cc20be5b.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x630.google.com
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

Add removable medium support via BlockDevOps (media change, eject,
and tray state), allow creating an empty drive without a drive
property, refresh or clear exact file-length tracking on medium
changes, and implement LOAD/UNLOAD, PREVENT ALLOW MEDIUM REMOVAL,
autoload-after-unload, and SCSI bus reset.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c | 212 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 210 insertions(+), 2 deletions(-)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 729a51a545..4632956113 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -106,6 +106,17 @@ struct SCSITapeState {
 
     /* A medium is present and the drive is loaded. */
     bool loaded;
+    /* PREVENT ALLOW MEDIUM REMOVAL state. */
+    bool removal_prevented;
+    /*
+     * The guest unloaded while removal was prevented: the cartridge was
+     * kept in the drive and rewound, and medium-access commands report
+     * NOT READY until a LOAD, a medium change or a reset.  With
+     * "autoload-after-unload" only TEST UNIT READY does, and the next
+     * medium access loads the tape again.
+     */
+    bool unload_hold;
+    bool autoload_after_unload;
 
     /* Mode parameters that MODE SELECT can change. */
     uint8_t dev_cfg_flags;      /* device configuration page, byte 8 */
@@ -1359,6 +1370,127 @@ static int scsi_tape_emulate_log_sense(SCSITapeReq *r, uint8_t *outbuf)
     return p - outbuf;
 }
 
+/*
+ * Removable medium.  A tape drive has no tray apart from its medium, so
+ * the tray is reported open exactly when no medium is loaded.  This is
+ * the only place where s->loaded changes.
+ */
+static bool scsi_tape_set_medium(SCSITapeState *s, bool load, Error **errp)
+{
+    BlockBackend *blk = s->qdev.conf.blk;
+
+    s->unload_hold = false;
+    if (load) {
+        if (!blkconf_apply_backend_options(&s->qdev.conf,
+                                           !blk_supports_write_perm(blk),
+                                           false, errp)) {
+            return false;
+        }
+        scsi_tape_rewind(s);
+        s->loaded = true;
+        scsi_tape_note_mount(s);
+        scsi_tape_refresh_exact_length(s);
+    } else {
+        s->loaded = false;
+        s->has_exact_len = false;
+        s->exact_len = 0;
+        scsi_tape_rewind(s);
+        /* Hold no permissions while empty; the next image may be read-only */
+        blk_set_perm(blk, 0, BLK_PERM_ALL, &error_abort);
+        s->can_resize = false;
+    }
+    return true;
+}
+
+static void scsi_tape_change_media_cb(void *opaque, bool load, Error **errp)
+{
+    SCSITapeState *s = opaque;
+
+    if (!scsi_tape_set_medium(s, load, errp)) {
+        return;
+    }
+    scsi_device_set_ua(&s->qdev, load ? SENSE_CODE(MEDIUM_CHANGED)
+                                      : SENSE_CODE(UNIT_ATTENTION_NO_MEDIUM));
+}
+
+static void scsi_tape_eject_request_cb(void *opaque, bool force)
+{
+    SCSITapeState *s = opaque;
+
+    if (force) {
+        s->removal_prevented = false;
+    }
+}
+
+static bool scsi_tape_is_tray_open(void *opaque)
+{
+    SCSITapeState *s = opaque;
+
+    return !s->loaded;
+}
+
+/*
+ * There is no is_medium_locked callback: PREVENT MEDIUM REMOVAL binds the
+ * guest's own UNLOAD, but the host can always eject or change the medium.
+ * Hosts commonly keep removal prevented for as long as a volume is in
+ * use, and the operator must still be able to take the tape out.
+ */
+static const BlockDevOps scsi_tape_block_ops = {
+    .change_media_cb  = scsi_tape_change_media_cb,
+    .eject_request_cb = scsi_tape_eject_request_cb,
+    .is_tray_open     = scsi_tape_is_tray_open,
+};
+
+static void scsi_tape_load_unload(SCSITapeReq *r, uint8_t *cdb)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    BlockBackend *blk = s->qdev.conf.blk;
+    bool load = cdb[4] & 0x01;
+    bool eot = cdb[4] & 0x04;
+
+    if (load && eot) {
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+        return;
+    }
+
+    if (load) {
+        if (!blk_is_inserted(blk)) {
+            scsi_tape_check_condition(r, SENSE_CODE(NO_MEDIUM));
+            return;
+        }
+        if (s->loaded) {
+            scsi_tape_rewind(s);
+            s->unload_hold = false;
+        } else if (!scsi_tape_set_medium(s, true, NULL)) {
+            scsi_tape_check_condition(r, SENSE_CODE(NO_MEDIUM));
+        }
+        return;
+    }
+
+    if (s->removal_prevented) {
+        /*
+         * UNLOAD while removal is prevented: the tape is rewound but
+         * stays in the drive, and medium-access commands report NOT
+         * READY until it is loaded again (SCSI-2 10.2.2).  With
+         * "autoload-after-unload" the unload also ends the prevent
+         * state, and the next medium-access command loads the tape again
+         * (see scsi_tape_send_command()).
+         */
+        scsi_tape_rewind(s);
+        if (s->autoload_after_unload) {
+            s->removal_prevented = false;
+        }
+        s->unload_hold = s->loaded;
+        return;
+    }
+
+    if (s->loaded) {
+        scsi_tape_set_medium(s, false, NULL);
+    }
+    /* Report the tray as opened; the image stays attached to the drive. */
+    blk_eject(blk, true);
+}
+
 static int scsi_tape_emulate_inquiry(SCSITapeReq *r, uint8_t *outbuf)
 {
     SCSITapeState *s = SCSI_TAPE(r->req.dev);
@@ -1428,6 +1560,25 @@ static bool scsi_tape_cmd_needs_no_medium(uint8_t opcode)
     case MODE_SENSE_10:
     case MODE_SELECT:
     case MODE_SELECT_10:
+    case ALLOW_MEDIUM_REMOVAL:
+    case LOAD_UNLOAD:
+        return true;
+    default:
+        return false;
+    }
+}
+
+/* With "autoload-after-unload": the commands that load a kept tape again */
+static bool scsi_tape_cmd_ends_unload_hold(uint8_t opcode)
+{
+    switch (opcode) {
+    case REWIND:
+    case SPACE:
+    case READ_6:
+    case WRITE_6:
+    case WRITE_FILEMARKS:
+    case ERASE:
+    case LOCATE_10:
         return true;
     default:
         return false;
@@ -1457,6 +1608,20 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
         return 0;
     }
 
+    if (s->unload_hold) {
+        if (!s->autoload_after_unload) {
+            if (!scsi_tape_cmd_needs_no_medium(buf[0])) {
+                scsi_tape_check_condition(r, SENSE_CODE(NO_MEDIUM));
+                return 0;
+            }
+        } else if (buf[0] == TEST_UNIT_READY) {
+            scsi_tape_check_condition(r, SENSE_CODE(NO_MEDIUM));
+            return 0;
+        } else if (scsi_tape_cmd_ends_unload_hold(buf[0])) {
+            s->unload_hold = false;
+        }
+    }
+
     switch (buf[0]) {
     case TEST_UNIT_READY:
         break;
@@ -1530,6 +1695,14 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
         buflen = scsi_tape_emulate_log_sense(r, outbuf);
         break;
 
+    case LOAD_UNLOAD:
+        scsi_tape_load_unload(r, buf);
+        break;
+
+    case ALLOW_MEDIUM_REMOVAL:
+        s->removal_prevented = buf[4] & 0x01;
+        break;
+
     case READ_POSITION:
         buflen = scsi_tape_read_position(r, outbuf);
         break;
@@ -1633,12 +1806,20 @@ static void scsi_tape_realize(SCSIDevice *dev, Error **errp)
 {
     SCSITapeState *s = SCSI_TAPE(dev);
     bool read_only;
+    int ret;
 
     if (!s->qdev.conf.blk) {
-        error_setg(errp, "drive property not set");
-        return;
+        /*
+         * An empty drive.  Note that an anonymous BlockBackend cannot be
+         * named in the monitor's "change" and "eject" commands; for that,
+         * use an empty named drive (-drive if=none,id=...) instead.
+         */
+        s->qdev.conf.blk = blk_new(qemu_get_aio_context(), 0, BLK_PERM_ALL);
+        ret = blk_attach_dev(s->qdev.conf.blk, &dev->qdev);
+        assert(ret == 0);
     }
 
+    /* An empty drive takes no write permission, so any image fits later. */
     read_only = !blk_is_inserted(s->qdev.conf.blk) ||
                 !blk_supports_write_perm(s->qdev.conf.blk);
     if (!blkconf_apply_backend_options(&s->qdev.conf, read_only, false,
@@ -1666,6 +1847,8 @@ static void scsi_tape_realize(SCSIDevice *dev, Error **errp)
     if (s->loaded) {
         scsi_tape_refresh_exact_length(s);
     }
+    s->removal_prevented = false;
+    s->unload_hold = false;
 
     /*
      * Power-on mode parameters: REW set; EOD defined 001, EEG and SEW
@@ -1676,6 +1859,28 @@ static void scsi_tape_realize(SCSIDevice *dev, Error **errp)
     s->dev_cfg_sel_comp = 0x01;
     s->compression = false;
     s->buffered_mode = true;
+
+    /* Last, so that is_tray_open never sees a half-initialized device. */
+    blk_set_dev_ops(s->qdev.conf.blk, &scsi_tape_block_ops, s);
+}
+
+/*
+ * Reset (including a SCSI bus reset from the HBA): a loaded tape goes
+ * back to BOP, the prevent state is cleared and the next command gets
+ * UNIT ATTENTION, SCSI BUS RESET OCCURRED.  A tape that an UNLOAD kept
+ * in the drive is ready again as well; SCSI-2 names only a load or a
+ * new volume for that, so this goes beyond the standard.
+ */
+static void scsi_tape_reset(DeviceState *dev)
+{
+    SCSITapeState *s = SCSI_TAPE(dev);
+
+    scsi_device_purge_requests(&s->qdev, SENSE_CODE(SCSI_BUS_RESET));
+    if (s->loaded) {
+        scsi_tape_rewind(s);
+    }
+    s->removal_prevented = false;
+    s->unload_hold = false;
 }
 
 static const Property scsi_tape_properties[] = {
@@ -1688,6 +1893,8 @@ static const Property scsi_tape_properties[] = {
     DEFINE_PROP_BOOL("eom-at-eod", SCSITapeState, eom_at_eod, false),
     DEFINE_PROP_BOOL("join-records", SCSITapeState, join_records, false),
     DEFINE_PROP_UINT32("capacity-mb", SCSITapeState, capacity_mb, 0),
+    DEFINE_PROP_BOOL("autoload-after-unload", SCSITapeState,
+                     autoload_after_unload, false),
 };
 
 static void scsi_tape_class_init(ObjectClass *klass, const void *data)
@@ -1699,6 +1906,7 @@ static void scsi_tape_class_init(ObjectClass *klass, const void *data)
     sc->alloc_req = scsi_tape_new_request;
     dc->desc = "virtual SCSI tape drive (SIMH .tap image)";
     device_class_set_props(dc, scsi_tape_properties);
+    device_class_set_legacy_reset(dc, scsi_tape_reset);
 }
 
 static const TypeInfo scsi_tape_info = {
-- 
2.56.1


