Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15679606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dsmoVI8F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtDX-0006Nq-6c; Sat, 02 Jan 2027 02:07:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCW-0003qV-Ir
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCS-0000eN-ET
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873606;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=f8D6/oMrFQwNW/nBJhj6rWqOmE31A6vxeFy61fMYFOE=;
 b=dsmoVI8FxOMiulEF00k9tsiXWyLpOb3cpDl3/eB6N6zBUPxGbLJCz5mgg7h9F4hU2cKl65
 YzFaWrYCHLx29UjHZoaFuYxsw4O19ZYQ154cVjFyUPWzN/cXPozoRQIG8WJKI5E8SrZB7z
 ZjQKUtNb10Fo2Rzq7+TpAjXtUHHuCRE=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-581-No7uFWbLOXuRDyEWLbHePQ-1; Sat,
 2 Jan 2027 07:06:44 +0000
X-MC-Unique: No7uFWbLOXuRDyEWLbHePQ-1
X-Mimecast-MFC-AGG-ID: No7uFWbLOXuRDyEWLbHePQ_1798873603
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F055219560AE; Sat,  2 Jan 2027 07:06:42 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 46F381800642; Sat,  2 Jan 2027 07:06:41 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:38 +0400
Subject: [PATCH v10 20/26] hw/display/vhost-user-gpu: fix the 2D scanout
 surface ownership
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-20-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4361;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=WIOv0XO2lnJf6oqk39fkPVZIs6Mjj43L3wW1GlHbrFs=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG9L+KsZolLAj0oHAZotCAGtEiLcMj7RjgVH
 Uq/NDwUG1iJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvQAKCRDa6OEJdZac
 5YllD/9US5ffYzTO6qQYapwE7+mWlHJcT0gZcGEeOjQKw4+0FTaKHGhbtGbwH6mfhn9VwYAC74I
 MXosHATC6R81bpRsgb2jcQiVMIXG/WUScpwD0stq3Ejz02xl1EsKo+7c58uyJ4hn92bZnuy0XDK
 fLf6mesksIoB+NIC0L0YbAmxASBoo6wTsFZ/v8XEPO2NkpjJMV6jUgds+tx7dV8b11QmLT78wCi
 fTibD+/cgFjRzJzF8uRkpSyUVFADnzhkZ41DAcVNozqOBZO/yynEf1p2fAaBr/11xlTG9zZRc+e
 pXX6PrQCQ5c0vBonw+pNMHC8PgXfVCXi5FujarLp6W5n09Av8boy+H3QKnaBjqvplfY9UOPjtr2
 7NlE5ToKo/if2uvXKC9lmDQjFs4RjGEwDJ8Y/SwaDEuTIokEHyCI/RN+hmgtBBl+AeRbEFmyKaj
 cMkv3zzjuP1ymFOvmvm1yhuegEq3/5o+U2CmniklSDZJNCdgh6C+lD9Lh6OblYVovLh0EGmiEbb
 iO2hjk0E45Vt6/sEHi87p6VMkifMP98VjiRNz0Gf1mykkRaUtIYymJ5IDXr/PxGT4IlLUdQEbyv
 6kQ6FHvD4p4Cxnntgmvls3oN/6T15ugPJn/616lu4lO9bsgOxb0iYMaCJtEAbmjvfsayp+BLnpw
 Tbwa4wwCIGER0ag==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VHOST_USER_GPU_SCANOUT creates virtio_gpu_scanout::ds, which the next
VHOST_USER_GPU_UPDATE installs on the console. Nothing tracks who owns
it afterwards.

Disabling the scanout (width == 0) installs a placeholder surface
through qemu_console_set_surface(), which frees the surface it replaces,
leaving ds dangling. The next VHOST_USER_GPU_UPDATE then composites into
the freed surface and installs it again. A surface not installed yet is
leaked instead when another scanout message replaces it.

Free ds only when the console did not install it, clear it whenever the
scanout changes, and drop updates that arrive without a scanout surface.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 39 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index abe8fa3ef95c..6233a0efc3bb 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -194,6 +194,19 @@ vhost_user_gpu_unblock(VhostUserGPU *g)
     vhost_user_gpu_send_msg(g, &msg);
 }
 
+/*
+ * A surface not installed on the console is owned by the device, the
+ * installed one is freed by qemu_console_set_surface().
+ */
+static void
+vhost_user_gpu_clear_scanout_ds(struct virtio_gpu_scanout *s)
+{
+    if (s->ds && s->ds != qemu_console_surface(s->con)) {
+        qemu_free_displaysurface(s->ds);
+    }
+    s->ds = NULL;
+}
+
 static void
 vhost_user_gpu_edid_reply(VhostUserGPU *g, uint32_t type, uint32_t scanout_id)
 {
@@ -272,16 +285,22 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
             return;
         }
 
+        if (m->width != 0 &&
+            !virtio_gpu_scanout_size_valid(m->width, m->height)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
+                m->scanout_id, m->width, m->height);
+            break;
+        }
+
         g->parent_obj.enable = 1;
         s = &g->parent_obj.scanout[m->scanout_id];
         con = s->con;
 
+        vhost_user_gpu_clear_scanout_ds(s);
+
         if (m->width == 0) {
             qemu_console_set_surface(con, NULL);
-        } else if (!virtio_gpu_scanout_size_valid(m->width, m->height)) {
-            qemu_log_mask(LOG_GUEST_ERROR,
-                          "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
-                          m->scanout_id, m->width, m->height);
         } else {
             s->ds = qemu_create_displaysurface(m->width, m->height);
             /* replace surface on next update */
@@ -321,7 +340,8 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         }
 
         g->parent_obj.enable = 1;
-        con = g->parent_obj.scanout[m->scanout_id].con;
+        s = &g->parent_obj.scanout[m->scanout_id];
+        con = s->con;
         dmabuf = g->dmabuf[m->scanout_id];
 
         if (dmabuf) {
@@ -330,6 +350,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         }
 
         if (fd == -1) {
+            vhost_user_gpu_clear_scanout_ds(s);
             qemu_console_gl_scanout_disable(con);
             g->dmabuf[m->scanout_id] = NULL;
             break;
@@ -340,6 +361,8 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
             modifier = m2->modifier;
         }
 
+        vhost_user_gpu_clear_scanout_ds(s);
+
         dmabuf = qemu_dmabuf_new(m->width, m->height,
                                  &offset, &stride, 0, 0,
                                  m->fd_width, m->fd_height,
@@ -388,6 +411,12 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 
         s = &g->parent_obj.scanout[m->scanout_id];
         con = s->con;
+        if (!s->ds) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "vhost-user-gpu: no 2D scanout surface"
+                          " for scanout %u\n", m->scanout_id);
+            break;
+        }
         pixman_image_t *image =
             pixman_image_create_bits(PIXMAN_x8r8g8b8,
                                      m->width,

-- 
2.56.1.663.g77904e546de3


