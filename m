Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEA6606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LJ+s1jLJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqdo-0001ce-3x; Wed, 30 Dec 2026 05:10:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdf-00013c-Ky
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdc-00061R-Oi
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625432;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5wGZh14mlYA3c8hWUe77lwlKitUYCoQuJhNX8pQ5JA0=;
 b=LJ+s1jLJISInKxPjVs7rRskbDJWxEhmqYGcOMCtf6ABPh6btmLDpaA8Ek17pYprCRtWc3l
 uchmoeWBpKWAcifxHQzf1x/8s1ApbQoUiF6uXD6ZWxqVX/zLgouKj0HxSWVFTnaF9x/hYK
 VQyZk0wm/HaABAy5XIBo/WfjM0vo5js=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-168-h0SxKD-dNtubXYpk4sT12Q-1; Wed,
 30 Dec 2026 10:10:27 +0000
X-MC-Unique: h0SxKD-dNtubXYpk4sT12Q-1
X-Mimecast-MFC-AGG-ID: h0SxKD-dNtubXYpk4sT12Q_1798625426
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BD57B180049F; Wed, 30 Dec 2026 10:10:26 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id AFDD218005BD; Wed, 30 Dec 2026 10:10:25 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:09:08 +0400
Subject: [PATCH v9 25/25] contrib/vhost-user-gpu: use the stride of the
 exported dmabuf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-issue-4848-v9-25-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=6536;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=7NjzGzZ4n00UEd23E6xvQQiMnQsvAeJErj0KvJ+SEQU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg87FsjEH3mI+OTnffjb9kdXqu3jYIWEATfS
 5fThSle59WJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYPAAKCRDa6OEJdZac
 5TdjD/9xTYwEj1iI+OHbLrtkANyEA/O2TheqGTfgRtFSmlVXzgA7+IK95o2fYojgZUHLXZ3Zt0w
 yuQfguswm/AY4Zt28TQwcyjFGB0mcozqK1S1OoRp3UFJYy+j8pY2+ntdoM2CYvma2zhAFU89qB3
 RVzmMFKGAS7oVA0j4x70jcaNFnPEVid1pJAFWGSFlBEYl9OK9HxNNj2LpekCUvgaIbFZbyGDplW
 3TqTZAyPuR/l0QalxvoVHRrF7ffmqLDjmXDUP+7cowFZ46gjPAGYdwpll6GEBekMDWlZktL3+qf
 MKd8sK988S9o1TON8K3SaJmy5tbcW1HYLaxylYjvRQi45EOCjd8ZUUdxZE+ZwQL54qZJ5vQCI8J
 glDvet73rni0AafraDJppdXP0Zhv55OrRar52GwoDrbyBo9QcN9YcWY8QmnpOo/pCZ8Ny5sOUXE
 jmbybnAg3MPJkTgddGl1ppsVTtuzxHeAGcR0nQqLnRuSgyRYj0iW6KQwedq9BoedST875oEBx/r
 Ex+z9OOKJ9ffSadL7dw6L7HSgWXowiWMrSLfpYu+kJsN5NWr44MvNKA0fp5mScol0mHvlYHvpdk
 rfLaph1TOpq4HXD75gVzUr28aSzR89i1dxy9GCqLx14PUukbOtqBJHJeR/ocbSzvw7H/fJwjzzy
 sUGoq+q1uot7JXA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virgl_renderer_get_fd_for_texture2() returns the stride and offset that
eglExportDMABUFImageMESA() gave the exported dmabuf. Use that stride.
Reject a scanout with a non-zero offset, as the scanout message has no
field to carry it.

This fixes dmabuf import/shared with Intel driver when the resolution
stride is not 256-byte aligned.

Reject multi-planar textures for now. Left for later (after 11.2
release): add new message / field for offset and multi-planes.

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/virgl.c | 78 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 66 insertions(+), 12 deletions(-)

diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
index b08f715bf1cb..52cd3f287799 100644
--- a/contrib/vhost-user-gpu/virgl.c
+++ b/contrib/vhost-user-gpu/virgl.c
@@ -19,6 +19,23 @@
 
 #include <epoxy/gl.h>
 
+/*
+ * VIRGL_CHECK_VERSION available since libvirglrenderer 1.0.1 and was fixed
+ * in 1.1.0. Undefine bugged version of the macro and provide our own.
+ */
+#if defined(VIRGL_CHECK_VERSION) && \
+    VIRGL_VERSION_MAJOR == 1 && VIRGL_VERSION_MINOR < 1
+#undef VIRGL_CHECK_VERSION
+#endif
+
+#ifndef VIRGL_CHECK_VERSION
+#define VIRGL_CHECK_VERSION(major, minor, micro) \
+    (VIRGL_VERSION_MAJOR > (major) || \
+     (VIRGL_VERSION_MAJOR == (major) && VIRGL_VERSION_MINOR > (minor)) || \
+     (VIRGL_VERSION_MAJOR == (major) && VIRGL_VERSION_MINOR == (minor) && \
+      VIRGL_VERSION_MICRO >= (micro)))
+#endif
+
 void
 vg_virgl_update_cursor_data(VuGpu *g, uint32_t resource_id,
                             gpointer data)
@@ -350,18 +367,25 @@ virgl_resource_detach_backing(VuGpu *g,
 static int
 virgl_get_resource_info_modifiers(uint32_t resource_id,
                                   struct virgl_renderer_resource_info *info,
-                                  uint64_t *modifiers)
+                                  uint64_t *modifiers,
+                                  int *planes)
 {
     int ret;
 #ifdef VIRGL_RENDERER_RESOURCE_INFO_EXT_VERSION
-    struct virgl_renderer_resource_info_ext info_ext;
+    struct virgl_renderer_resource_info_ext info_ext = { 0 };
     ret = virgl_renderer_resource_get_info_ext(resource_id, &info_ext);
     if (ret) {
         return ret;
     }
 
     *info = info_ext.base;
-    *modifiers = info_ext.modifiers;
+    if (info_ext.has_dmabuf_export) {
+        *modifiers = info_ext.modifiers;
+        *planes = info_ext.planes;
+    } else {
+        *modifiers = 0;
+        *planes = 1;
+    }
 #else
     ret = virgl_renderer_resource_get_info(resource_id, info);
     if (ret) {
@@ -373,6 +397,7 @@ virgl_get_resource_info_modifiers(uint32_t resource_id,
      * getting the modifiers was not possible.
      */
     *modifiers = 0;
+    *planes = 1;
 #endif
 
     return 0;
@@ -399,8 +424,9 @@ virgl_cmd_set_scanout(VuGpu *g,
 
     if (ss.resource_id) {
         uint64_t modifiers = 0;
+        int planes = 1;
         ret = virgl_get_resource_info_modifiers(ss.resource_id, &info,
-                                                &modifiers);
+                                                &modifiers, &planes);
         if (ret) {
             g_critical("%s: illegal resource specified %d\n",
                        __func__, ss.resource_id);
@@ -408,6 +434,12 @@ virgl_cmd_set_scanout(VuGpu *g,
             return;
         }
 
+        if (planes > 1) {
+            g_critical("%s: multi-planar resource %d is not supported\n",
+                       __func__, ss.resource_id);
+            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+            return;
+        }
         if (!virtio_gpu_scanout_bounds_valid(ss.r.x, ss.r.y,
                                              ss.r.width, ss.r.height,
                                              info.width, info.height)) {
@@ -419,20 +451,42 @@ virgl_cmd_set_scanout(VuGpu *g,
             cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
             return;
         }
-        if (info.stride <= 0) {
+
+        int fd = -1;
+        int stride = info.stride;
+        int offset = 0;
+        bool exported = false;
+
+#if VIRGL_CHECK_VERSION(0, 7, 0)
+        exported = virgl_renderer_get_fd_for_texture2(info.tex_id, &fd,
+                                                      &stride, &offset) == 0;
+#endif
+        if (!exported) {
+            stride = info.stride;
+            offset = 0;
+            if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
+                g_critical("%s: failed to get fd for texture\n", __func__);
+                cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+                return;
+            }
+        }
+        assert(fd >= 0);
+
+        if (stride <= 0) {
             g_critical("%s: illegal stride %d for resource %d\n",
-                       __func__, info.stride, ss.resource_id);
+                       __func__, stride, ss.resource_id);
+            close(fd);
             cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
             return;
         }
 
-        int fd = -1;
-        if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
-            g_critical("%s: failed to get fd for texture\n", __func__);
-            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
+        if (offset) {
+            /* the scanout message has no field to carry the buffer offset */
+            g_critical("%s: unsupported dmabuf offset %d\n", __func__, offset);
+            close(fd);
+            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
             return;
         }
-        assert(fd >= 0);
         VhostUserGpuMsg msg = {
             .payload.dmabuf_scanout.scanout_id = ss.scanout_id,
             .payload.dmabuf_scanout.x =  ss.r.x,
@@ -441,7 +495,7 @@ virgl_cmd_set_scanout(VuGpu *g,
             .payload.dmabuf_scanout.height = ss.r.height,
             .payload.dmabuf_scanout.fd_width = info.width,
             .payload.dmabuf_scanout.fd_height = info.height,
-            .payload.dmabuf_scanout.fd_stride = info.stride,
+            .payload.dmabuf_scanout.fd_stride = stride,
             .payload.dmabuf_scanout.fd_flags = info.flags,
             .payload.dmabuf_scanout.fd_drm_fourcc = info.drm_fourcc
         };

-- 
2.56.1.663.g77904e546de3


