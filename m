Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8308606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EZ6PvOv2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PAESfIIf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjO8Y-0002bJ-58; Thu, 31 Dec 2026 16:56:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8W-0002aR-32
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8U-00057f-A0
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754197;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=whVaqDPdNT8fn3o7/NbfEVjhEpeK8KGumV0ceFmsJ4o=;
 b=EZ6PvOv2jTMOOipIz7eVtvE7/H8rr6m0N0inQzUyRuogaNQZg6/yxcfPvTHiZ5FkEvgzrN
 3zOiaDZKOYUB9Rv36GyrNQ4wfhnYBubjtvj2D3NwoaM7KcJy3TjvsEqCag7StdNGELJWH/
 Nn5MLnok0AXMVu3DXxf2we9Tt1He8QQ=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-383-yotPmQUYOd-T4jF7zJv3rQ-1; Thu, 31 Dec 2026 21:56:35 +0000
X-MC-Unique: yotPmQUYOd-T4jF7zJv3rQ-1
X-Mimecast-MFC-AGG-ID: yotPmQUYOd-T4jF7zJv3rQ_1798754195
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9264e2269easo127615106d6.0
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 13:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798754195; x=1799358995; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=whVaqDPdNT8fn3o7/NbfEVjhEpeK8KGumV0ceFmsJ4o=;
 b=PAESfIIfmEqtnapbNZFaTRM6HT5C6UtG7++khirHXY9jxiWY8iDVOe7lbNDBUYDA4U
 LuqWaabBM9lTvLqvyl0nGGp+8KAZumqinDN2aYgouTt947/iZYSTAx14QRfgyZRXmQv7
 21vqzO+lvETWzkJhNw6hCA/0hkkSrbNxjI29nAYCcxbRamqhbAmQA5lNTys6rYt7PX9l
 Dp9hHuwZqS3N1Wry6PqfvAkBqfmadE4aCR/6q97/Tztt7oHOmd1YsI2X4umX4XIpO8xa
 WJ6HhbNRQWEC3Wi7sIJnUHsDfch5KenO+1MmO2AfeDjER0Pb7Pl8LEWMuQ3cO6asCrfl
 Ygnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754195; x=1799358995;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=whVaqDPdNT8fn3o7/NbfEVjhEpeK8KGumV0ceFmsJ4o=;
 b=tbNHDSp01Di/UvoX2UKVc1YUCzAhl97o+I9aIdS+KIdA/yBmrB0fHGGX1WrIHYw8Xi
 grkJuk6OYmJqq0VbdNl8PH/spufCaY5ZpmlFsB7+L6qroxurxW93iYdjGLZZjYoZAKvs
 8GrsWeNDPG/6DurBZg1jFzQvJ0KnlqMcxEfKyun03YQK/OJSBMX6SBpweJHL4Zxj/f5H
 XN9oPGHKhXa45kqLveF1Wh6nRPDxaslxnUegLMmFIy+vkB5TiRdnSn2QLc4e2sD9bUIr
 q2cE3nY25PasLiv06jTHCnvaHCcJae7qD7ixp4qfd4Jkuw3f4YHJtQ/aRIfZP1xTMhqu
 bG5A==
X-Gm-Message-State: AB4q+uHG7pTN5i8e24zr7x94TQUfUzMQyDdistsa0/DlwRgPgCaTbKOW
 jF55x/DJieaXsSS6FT4XYq4d307GJ6TyvRkIV91GMBVjtYkb0klz7FB4ujFGi06xfJmXWvETbL6
 4MK/pM+3TniOqd+yKGQcx529T9iESmwQ3nUdFonNTwi4AWIiIACROtlI4aNBq02jKyqn4vyeP80
 PyYvMbHtxtWuR9116Bb6RVZcVcsg9BXwn4O8H4Kg==
X-Gm-Gg: AZFdTZffk5mfm/cjy1az41gGWzWCEaAzoM4aNS68wGQEZmDJxynjwGxx4RTrIlSpKfT
 dOjePWDR5SDVyBf0ps1Xm5Au2lyAyG2k9iq9PLcBkQRTChpLPnr0QzcSzVFXX1LOs7hF2AbrCzs
 GMAlUb2sY81Tb8a13lc8iJ1crz60f58zwaXhrnCi0S/dMacy9eXM4nse3AMVU9W6AOWeUZrXrfv
 AMWCHxyMDucHcATvGnv0OsgFL1ImZibwn9r0rOt+dU7oGScKpp3ChM75RiUjiz2Fi8j1+znjtaS
 jtF78j6EO5hINEkwxGbtwFCdurEmkbJn03RVGwFlLh1lF3W5DK/GKb1QfcFFpsePIcYKJgqEuhH
 6K2sY1VF/XDk5g8xaQq1FBgQk0xw5ppaIl4X0Ex9m3z0aOfiaeNcNVe4=
X-Received: by 2002:ad4:5c63:0:b0:924:952c:d10d with SMTP id
 6a1803df08f44-9249fc97c8emr589813806d6.22.1798754195086; 
 Thu, 31 Dec 2026 13:56:35 -0800 (PST)
X-Received: by 2002:ad4:5c63:0:b0:924:952c:d10d with SMTP id
 6a1803df08f44-9249fc97c8emr589813476d6.22.1798754194438; 
 Thu, 31 Dec 2026 13:56:34 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92484c67a98sm288150366d6.43.2026.12.31.13.56.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:33 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH v3 7/9] arm/machine: Convert cpu_post_load() to take Error**
Date: Thu, 31 Dec 2026 16:56:18 -0500
Message-ID: <20261231215620.2067480-8-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231215620.2067480-1-peterx@redhat.com>
References: <20261231215620.2067480-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert it to post_load_errp() version, so as to be able to report verbose
errors when hit.

A few things to mention:

- The old "fail" count won't work with Error** easily, maintain a string
  that keeps all failing registers, per Eric's request.

- Provide simple error strings for the cases where the lower function
  doesn't yet take an Error**.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 target/arm/machine.c | 59 ++++++++++++++++++++++++++------------------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/target/arm/machine.c b/target/arm/machine.c
index 5ac5d7c960..98c5b991a5 100644
--- a/target/arm/machine.c
+++ b/target/arm/machine.c
@@ -11,6 +11,7 @@
 #include "migration/qemu-file-types.h"
 #include "migration/vmstate.h"
 #include "target/arm/gtimer.h"
+#include "qapi/error.h"
 
 static bool vfp_needed(void *opaque)
 {
@@ -1150,11 +1151,15 @@ static void handle_cpreg_missing_in_incoming_stream(ARMCPU *cpu, uint64_t kvmidx
 /*
  * Handle the situation where @kvmidx is in the incoming
  * stream but not on destination. This fails the migration if
- * no cpreg mig tolerance is matched for this @kvmidx
- * Return true if the migration should eventually fail
+ * no cpreg mig tolerance is matched for this @kvmidx.
+ *
+ * On mismatch, append the register name to @bad_regs rather than failing
+ * right away, so that a single migration attempt reports every offending
+ * register instead of only the first one.
  */
-static bool
-handle_cpreg_only_in_incoming_stream(ARMCPU *cpu, uint64_t kvmidx, uint64_t value)
+static void
+handle_cpreg_only_in_incoming_stream(ARMCPU *cpu, uint64_t kvmidx,
+                                     uint64_t value, GString *bad_regs)
 {
     g_autofree gchar *name = print_register_name(kvmidx);
 
@@ -1163,18 +1168,16 @@ handle_cpreg_only_in_incoming_stream(ARMCPU *cpu, uint64_t kvmidx, uint64_t valu
         arm_cpu_match_cpreg_mig_tolerance(cpu, kvmidx,
                                           value, 0, ToleranceOnlySrcTestValue)) {
         trace_tolerate_cpreg_only_in_incoming_stream(name);
-        return false;
+        return;
     }
-    error_report("%s: %s in the incoming stream but unknown on the "
-                 "destination: fail migration", __func__, name);
-    return true;
+    g_string_append_printf(bad_regs, "%s%s", bad_regs->len ? ", " : "", name);
 }
 
-static int cpu_post_load(void *opaque, int version_id)
+static bool cpu_post_load(void *opaque, int version_id, Error **errp)
 {
+    g_autoptr(GString) bad_cpregs = g_string_new(NULL);
     ARMCPU *cpu = opaque;
     CPUARMState *env = &cpu->env;
-    bool fail = false;
     bool ignore_s_regs;
     int i, v;
 
@@ -1229,9 +1232,10 @@ static int cpu_post_load(void *opaque, int version_id)
             continue;
         }
         if (cpu->cpreg_vmstate_indexes[v] < cpu->cpreg_indexes[i]) {
-            fail = handle_cpreg_only_in_incoming_stream(cpu,
-                                                        cpu->cpreg_vmstate_indexes[v],
-                                                        cpu->cpreg_vmstate_values[v]);
+            handle_cpreg_only_in_incoming_stream(cpu,
+                                                 cpu->cpreg_vmstate_indexes[v],
+                                                 cpu->cpreg_vmstate_values[v],
+                                                 bad_cpregs);
             v++;
             continue;
         }
@@ -1278,21 +1282,26 @@ static int cpu_post_load(void *opaque, int version_id)
      * still regs in the input stream, continue parsing the vmstate array
      */
     for ( ; v < cpu->cpreg_vmstate_array_len; v++) {
-        fail = handle_cpreg_only_in_incoming_stream(cpu,
-                                                    cpu->cpreg_vmstate_indexes[v],
-                                                    cpu->cpreg_vmstate_values[v]);
+        handle_cpreg_only_in_incoming_stream(cpu, cpu->cpreg_vmstate_indexes[v],
+                                             cpu->cpreg_vmstate_values[v],
+                                             bad_cpregs);
     }
-    if (fail) {
-        return -1;
+
+    if (bad_cpregs->len) {
+        error_setg(errp, "cpreg(s) in the incoming stream but unknown on the "
+                   "destination: %s", bad_cpregs->str);
+        return false;
     }
 
     if (kvm_enabled()) {
         if (!kvm_arm_cpu_post_load(cpu)) {
-            return -1;
+            error_setg(errp, "kvm_arm_cpu_post_load() failed");
+            return false;
         }
     } else {
         if (!write_list_to_cpustate(cpu)) {
-            return -1;
+            error_setg(errp, "write_list_to_cpustate() failed");
+            return false;
         }
     }
 
@@ -1307,7 +1316,8 @@ static int cpu_post_load(void *opaque, int version_id)
      * thumb_tr_translate_insn().
      */
     if (!is_a64(env) && env->thumb && (env->regs[15] & 1)) {
-        return -1;
+        error_setg(errp, "Misaligned thumb pc");
+        return false;
     }
 
     if (tcg_enabled()) {
@@ -1325,7 +1335,8 @@ static int cpu_post_load(void *opaque, int version_id)
                       FPCR_LTPSIZE_SHIFT, FPCR_LTPSIZE_LENGTH) != 4 ||
             extract32(env->v7m.fpdscr[M_REG_S],
                       FPCR_LTPSIZE_SHIFT, FPCR_LTPSIZE_LENGTH) != 4) {
-            return -1;
+            error_setg(errp, "Bogus fpdscr[] values");
+            return false;
         }
     }
 
@@ -1337,7 +1348,7 @@ static int cpu_post_load(void *opaque, int version_id)
         arm_rebuild_hflags(env);
     }
 
-    return 0;
+    return true;
 }
 
 const VMStateDescription vmstate_arm_cpu = {
@@ -1347,7 +1358,7 @@ const VMStateDescription vmstate_arm_cpu = {
     .pre_save = cpu_pre_save,
     .post_save = cpu_post_save,
     .pre_load = cpu_pre_load,
-    .post_load = cpu_post_load,
+    .post_load_errp = cpu_post_load,
     .fields = (const VMStateField[]) {
         VMSTATE_UINT32_ARRAY(env.regs, ARMCPU, 16),
         VMSTATE_UINT64_ARRAY(env.xregs, ARMCPU, 32),
-- 
2.56.0


