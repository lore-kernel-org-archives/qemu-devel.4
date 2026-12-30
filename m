Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC77606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vzwn91qS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqdH-0008Rl-AX; Wed, 30 Dec 2026 05:10:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdG-0008Qd-2T
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdE-0002v1-9k
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625407;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=J64K2g83RA4YDQ62AG0nWIY9e045LmsXdtF7zkx+Jo0=;
 b=Vzwn91qSQHLDqsW2LP5qQjoSvwA9ldySMAdqzlqePrCEUxVISrAE1KYWGaOc06bTS5/Z4b
 q9LoJRkwFLSQff5UL/CkFWq73IADY8xRA8/YusxlL7gaZk4zinl04brEiW1OoX+VVbSCFO
 RZwCcjPfxBbAAR3ziQMghM71HDKaB90=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-556-AcNekM9OPbu_5OOzGLCGEg-1; Wed,
 30 Dec 2026 10:10:05 +0000
X-MC-Unique: AcNekM9OPbu_5OOzGLCGEg-1
X-Mimecast-MFC-AGG-ID: AcNekM9OPbu_5OOzGLCGEg_1798625404
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 37388195609E; Wed, 30 Dec 2026 10:10:04 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A11891801A7D; Wed, 30 Dec 2026 10:10:02 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:09:01 +0400
Subject: [PATCH v9 18/25] hw/display/vhost-user-gpu: check the scanout size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-issue-4848-v9-18-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4709;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=yPqnTLQLSW34TATWMLn1YOU06aaKHp/5d/B9CZMaVGo=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg7jGcvRLoJqiw6InufNGtTEZO3OZCK6dDbL
 p8up/LrzviJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYOwAKCRDa6OEJdZac
 5dAkEACyTIW9zXGwuOtM56YhYATuLc9h3Ezwlm59fT4UV0oayqa8dyWS6wosd/O+zYPgIEsFUof
 KhEMywXi9yMHc64Q7FKsn8sBCsCLOY3R1VEvn7MGIY4QmpljPLwi2JwNh2Pes9aXGYOQsJDoQbQ
 bus986bTvJOXCkeWh2MxYKXItKK9eO5HJkrVl7e9LpQfJZkyV61W3yogyArjkkHiwgbnYV9ILKE
 Gpn9d8KX+QbkK3P1pbJA6KDlpeoUh4sV9grkqAbI5NL+XyOzC8ByIormhnBcn7ilNHWx70c89ls
 qOfhGBJmfxHN/Bt1Xtk4yVSEIw0eVA/ee5FNjnLcAgm2yzP3Q5L6FDCO7HnzzqkXEpcCabmV9Y7
 dC70LfgBq1INI3tNZzAHCgMgw5V1Azok6XSQMAKYkFyaMpFeaP0fMiNz0H9rLMQiksQn2rcCmd8
 io4dy5zgECyt/AThoBpB2XOjjpO6IdEeD5rJ7q3CMRme8JNUxqgMh6OsU3yDxjHLCHyadYQ9mSK
 4ey3jp0qr91pEQoUMM3rDTSvWOEUWwOXKWM1bKFGxH6lmLWu+TPFd6ZcR7vrXrmyZCoZMrywgm2
 jrNqnB3jz1u0c/Lx9tCQVBGA0P5XElf9YSCvqasnAMMdjX5DOiD5bF4O/6vOibpzD9RA2mr364U
 MX6ZbNmIZRknyVA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the same 16x16 minimum of virtio_gpu_check_scanout_bounds(), and
bound the size to 16384, which keeps a surface within reasonable memory
limits. For a dmabuf scanout, also check that the rectangle fits in the
buffer, and that the stride fits in an int for the GL and dbus consumers.

The buffer content stays opaque: with a compression modifier the stride
may be smaller than width * bpp, and for an unknown fourcc it cannot be
derived, so checking it would reject valid buffers or be skipped.

Put the checks in a shared header, so the vhost-user backend can apply
the same bounds.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 MAINTAINERS                            |  1 +
 hw/display/vhost-user-gpu.c            | 20 ++++++++++++++++++++
 include/hw/virtio/virtio-gpu-scanout.h | 34 ++++++++++++++++++++++++++++++++++
 3 files changed, 55 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0215b232c581..e71359fb331a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3026,6 +3026,7 @@ S: Odd Fixes
 F: hw/display/virtio-gpu*
 F: hw/display/virtio-vga.*
 F: include/hw/virtio/virtio-gpu.h
+F: include/hw/virtio/virtio-gpu-scanout.h
 F: docs/system/devices/virtio/virtio-gpu.rst
 F: tests/functional/aarch64/test_virt_gpu.py
 F: tests/functional/x86_64/test_virtio_gpu.py
diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index b0936a54f05e..d45bcb41157d 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -12,9 +12,11 @@
 
 #include "qemu/osdep.h"
 #include "qemu/error-report.h"
+#include "qemu/log.h"
 #include "qemu/sockets.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/virtio/virtio-gpu.h"
+#include "hw/virtio/virtio-gpu-scanout.h"
 #include "chardev/char-fe.h"
 #include "qapi/error.h"
 #include "migration/blocker.h"
@@ -276,6 +278,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 
         if (m->width == 0) {
             qemu_console_set_surface(con, NULL);
+        } else if (!virtio_gpu_scanout_size_valid(m->width, m->height)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
+                          m->scanout_id, m->width, m->height);
         } else {
             s->ds = qemu_create_displaysurface(m->width, m->height);
             /* replace surface on next update */
@@ -300,6 +306,20 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
             break;
         }
 
+        if (fd != -1 &&
+            (!virtio_gpu_scanout_bounds_valid(m->x, m->y,
+                                              m->width, m->height,
+                                              m->fd_width, m->fd_height) ||
+             m->fd_stride > INT_MAX)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "vhost-user-gpu: invalid dmabuf scanout %u:"
+                          " %ux%u+%u+%u, stride %u for %ux%u buffer\n",
+                          m->scanout_id, m->width, m->height, m->x, m->y,
+                          m->fd_stride, m->fd_width, m->fd_height);
+            close(fd);
+            break;
+        }
+
         g->parent_obj.enable = 1;
         con = g->parent_obj.scanout[m->scanout_id].con;
         dmabuf = g->dmabuf[m->scanout_id];
diff --git a/include/hw/virtio/virtio-gpu-scanout.h b/include/hw/virtio/virtio-gpu-scanout.h
new file mode 100644
index 000000000000..62cdaaad2172
--- /dev/null
+++ b/include/hw/virtio/virtio-gpu-scanout.h
@@ -0,0 +1,34 @@
+/*
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright Red Hat, Inc. 2026
+ */
+
+#ifndef HW_VIRTIO_GPU_SCANOUT_H
+#define HW_VIRTIO_GPU_SCANOUT_H
+
+/* bound the surface allocated for a scanout */
+#define VIRTIO_GPU_SCANOUT_MIN_DIM 16
+#define VIRTIO_GPU_SCANOUT_MAX_DIM 16384
+
+static inline bool
+virtio_gpu_scanout_size_valid(uint32_t width, uint32_t height)
+{
+    return width >= VIRTIO_GPU_SCANOUT_MIN_DIM &&
+           height >= VIRTIO_GPU_SCANOUT_MIN_DIM &&
+           width <= VIRTIO_GPU_SCANOUT_MAX_DIM &&
+           height <= VIRTIO_GPU_SCANOUT_MAX_DIM;
+}
+
+static inline bool
+virtio_gpu_scanout_bounds_valid(uint32_t x, uint32_t y,
+                                uint32_t width, uint32_t height,
+                                uint32_t buffer_width,
+                                uint32_t buffer_height)
+{
+    return virtio_gpu_scanout_size_valid(width, height) &&
+           (uint64_t)x + width <= buffer_width &&
+           (uint64_t)y + height <= buffer_height;
+}
+
+#endif

-- 
2.56.1.663.g77904e546de3


