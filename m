Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E220606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KDZGmkDu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtDP-0005Je-PS; Sat, 02 Jan 2027 02:07:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCm-00046Z-FT
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:07:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCi-00024p-JJ
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:07:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873623;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=kw040d324zfNInAWGKSpqJHpGLbTz+nq2njvyAhcycY=;
 b=KDZGmkDuEC1j0VHingYSXGStRQmzMFeYN3ZvPJksr7OCyiPtozexwA275PpA423vevmAJR
 O6kMvayNcp9yC0SnAmgajfq4VXbw+sQnJfHq1pd55Jp8fNuZe7ajvaET8jAY8VvjGUnjvU
 2Xwn5bWCHtGcpBuM8eOj9zEfHEA1a1E=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-402-3cUii6aMOb6lRT8pJeK4hw-1; Sat,
 2 Jan 2027 07:06:59 +0000
X-MC-Unique: 3cUii6aMOb6lRT8pJeK4hw-1
X-Mimecast-MFC-AGG-ID: 3cUii6aMOb6lRT8pJeK4hw_1798873618
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D09AF18005B4; Sat,  2 Jan 2027 07:06:58 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A48EE195609D; Sat,  2 Jan 2027 07:06:57 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:43 +0400
Subject: [PATCH v10 25/26] contrib/vhost-user-gpu: use the stride of the
 exported dmabuf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-25-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=6829;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=vidN6gMroi3ssey6ctqnbjbVwnEdPZMH5e6l3SBgQ3g=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG9wETXu4GMB2K2rHyyWwTozTB8tMLAwdLoA
 bOAsNtb0YSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvQAKCRDa6OEJdZac
 5VsID/9TIYQhZYszFEV76a5HXF8TiNjXFE9LrN18D4qZxGqy93f/bLBDBpM+psI8xWywJGSaGOg
 NAKm+N4XVuE9SBOKSOWGng95btKHxWRwI5mIFPUm/eLo50AUdJ1WXexaR+3uwR4BIEbszzEsAuj
 ZmWcxKBGTBM0reF+2Iu+Fkp4GY0cAiDrendy93KWriMqdGdwbFIUZBflriJKsnmCD53LKBYAJje
 +QutEQJZJfNDI5pkx807g4d8rJO3n369tq+pC5FajcnUVdME/H3QLYerO4WTLPJci9HCXTTfN++
 mHqDlZDMalJttfQyES5uR8qib/Qz/x4gjoj4v6n3vRaW/PPevQ+md8kRpBzCztujr7s1ceFL+Qs
 jzQVJDkZ5JkPbc0N2W2Pjajnx3mttWMI3oQOr4LAMqTOV6UwqBmyV684AODTmmiPJRg3KM/c2qJ
 Ec2ILNAFLd1zwznkccFtJCum/22XseinVu/afSYG7kBCJPZN3GcsgcnAFkgniZqfnhRUUes53Ob
 QBsU9u8nCD2Lj2fL6j1uaB52KF1l1ElNHwnCJvkbPtO6dXWwfaIIt+yVaqYty7n4CYvTmNhovbV
 0i3Rfd7lSbDOuTojieJdyl4TM+Q0hfVcPRFO8KL+/NyuyivNl++GXvu4Bxn0fvlAENNVIZN77PI
 k2UTT9CgQB6Hsog==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

When the resource has no dmabuf export information, use
DRM_FORMAT_MOD_INVALID instead of a zero modifier, which means linear.

Reject multi-planar textures for now. Left for later (after 11.2
release): add new message / field for offset and multi-planes.

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/virgl.c | 79 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 67 insertions(+), 12 deletions(-)

diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
index b08f715bf1cb..e9467c6f653d 100644
--- a/contrib/vhost-user-gpu/virgl.c
+++ b/contrib/vhost-user-gpu/virgl.c
@@ -16,9 +16,27 @@
 #include <virglrenderer.h>
 #include "virgl.h"
 #include "hw/virtio/virtio-gpu-scanout.h"
+#include "standard-headers/drm/drm_fourcc.h"
 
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
@@ -350,18 +368,25 @@ virgl_resource_detach_backing(VuGpu *g,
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
+        *modifiers = DRM_FORMAT_MOD_INVALID;
+        *planes = 1;
+    }
 #else
     ret = virgl_renderer_resource_get_info(resource_id, info);
     if (ret) {
@@ -373,6 +398,7 @@ virgl_get_resource_info_modifiers(uint32_t resource_id,
      * getting the modifiers was not possible.
      */
     *modifiers = 0;
+    *planes = 1;
 #endif
 
     return 0;
@@ -399,8 +425,9 @@ virgl_cmd_set_scanout(VuGpu *g,
 
     if (ss.resource_id) {
         uint64_t modifiers = 0;
+        int planes = 1;
         ret = virgl_get_resource_info_modifiers(ss.resource_id, &info,
-                                                &modifiers);
+                                                &modifiers, &planes);
         if (ret) {
             g_critical("%s: illegal resource specified %d\n",
                        __func__, ss.resource_id);
@@ -408,6 +435,12 @@ virgl_cmd_set_scanout(VuGpu *g,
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
@@ -419,20 +452,42 @@ virgl_cmd_set_scanout(VuGpu *g,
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
@@ -441,7 +496,7 @@ virgl_cmd_set_scanout(VuGpu *g,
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


