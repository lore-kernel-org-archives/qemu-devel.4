Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D48606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=acguJgTt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqcb-0007tE-KX; Wed, 30 Dec 2026 05:09:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqca-0007t3-H6
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:09:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqcY-0004ja-Jh
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:09:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625365;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ok6zFhQaJxUTW8J9R7ud+iAg6Ti/OJYpL3BVC56xy7I=;
 b=acguJgTtDA/+a08cmXgnmz967HeUkyo7wXwjluoFntAWwy7M1C/yBkuLKs3rNhS635Mvrc
 9yDd/3xtmLLtJwXMN79o2y3Vg7Vi6PvMsoWOA5G6bmkxIgxq3a+JB4V5kbSheOCp5f4x62
 e8y+9AkOnT3aVoWFGniJh5BiVX4Wvuc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-587-2p-tWyodO3ekI2-93grA8Q-1; Wed,
 30 Dec 2026 10:09:23 +0000
X-MC-Unique: 2p-tWyodO3ekI2-93grA8Q-1
X-Mimecast-MFC-AGG-ID: 2p-tWyodO3ekI2-93grA8Q_1798625362
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 323B419560A2; Wed, 30 Dec 2026 10:09:22 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 088FE3001D9B; Wed, 30 Dec 2026 10:09:20 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:08:48 +0400
Subject: [PATCH v9 05/25] contrib/vhost-user-gpu: report frontend send
 failures to the guest
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-issue-4848-v9-5-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=8702;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=/OCZ2AtwEIuPvn0uFF9TZ0mLl4snhrx6XnVfVt9wvss=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg6y77z1kZOsxqnBpUQJYmyJuqIMbXb/NOlz
 2uv5IOPsxmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYOgAKCRDa6OEJdZac
 5YfWD/4lKuAbQwqU12qblqk+sMyE/Zh3YRnT3PehzF3oKB8GGyxo48gvtzLNNp1CcGnc39UuH6x
 lkL+pkIZTHFzf5M31BuiaPJn83TCxqnMDvuKE52y2KVV4xziJBs+mBfxQAvQQmiB++lt/TJRnhe
 7PuEYUaylmnai7fbA2Rrn5YMVdGRL10GSQfwFkwBdsbmBiZg7JFKBytT2FwH7AhxcBKcrMtitLj
 N8MHvFvrHUXYb5tRX6hIuzWi30rnp3hxDKqIsezQo0C/MBaPi5cvtjGxxRPMSjnVirvWBO03r5W
 ztFpRGGDFRw4F1eofYczdt3InFB5z1M9+tLPf6MpDkdNQJMqADIW5jefWny5+DXViBhTiW+EsAR
 ML/PEoxsqtJFUxfFsm2LK9gGUNAZOrzPGiEhLkBhcgR7is8DV8AyXE7LHf/lc5h+JstHbuepvNw
 DuqsClJSb75vkOVhVN2K1Q3wyTU9FXRIf2AjblP0UGSw70YRaEoY9RZ1H8vsTPkLaMUwDK0E7AF
 G6tc63Ttg/Q7f7LxKotiVez6bo6gOnxgHtkoFlKm8897GJXc1rmPYo+WVZBFaaR2urmdNhBjgvX
 6tSaoIpygr7JBr9u0BL4BQejnGBViYoWhdiS38wxBNN+pnd5S68RGugFIzH5vNGP2cc1VaMSuZG
 XK3I9AB1hpu1Vog==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vg_send_msg() closes the GPU socket when a write fails, but returns
nothing, so commands that depend on the frontend complete with
VIRTIO_GPU_RESP_OK_NODATA even though nothing reached it.

Worse, GET_DISPLAY_INFO, GET_EDID, RESOURCE_FLUSH and the protocol
feature negotiation then register a reply source on the closed socket.
The reply never comes, so wait_in stays set and the control queue is
blocked for good.

Return whether the message was sent, complete the command with
VIRTIO_GPU_RESP_ERR_UNSPEC when it was not, and do not wait for a reply
in that case. Resource unref and scanout disable are done on the backend
side regardless, so they still complete successfully.

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 76 ++++++++++++++++++++++++---------
 contrib/vhost-user-gpu/virgl.c          | 14 ++++--
 contrib/vhost-user-gpu/vugpu.h          |  4 +-
 3 files changed, 69 insertions(+), 25 deletions(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index bdaa21721b42..c2465dcd999a 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -142,12 +142,18 @@ source_wait_cb(gint fd, GIOCondition condition, gpointer user_data)
     return G_SOURCE_REMOVE;
 }
 
-void
+bool
 vg_wait_ok(VuGpu *g)
 {
     assert(g->wait_in == 0);
+
+    if (g->sock_fd < 0) {
+        return false;
+    }
+
     g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
                                source_wait_cb, g);
+    return true;
 }
 
 static ssize_t
@@ -210,13 +216,16 @@ vg_sock_fd_write(int sock, const void *buf, ssize_t buflen, int fd)
     return total;
 }
 
-void
+bool
 vg_send_msg(VuGpu *vg, const VhostUserGpuMsg *msg, int fd)
 {
     if (vg_sock_fd_write(vg->sock_fd, msg,
                          VHOST_USER_GPU_HDR_SIZE + msg->size, fd) < 0) {
         vg_sock_fd_close(vg);
+        return false;
     }
+
+    return true;
 }
 
 bool
@@ -330,7 +339,10 @@ vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
 
     assert(vg->wait_in == 0);
 
-    vg_send_msg(vg, &msg, -1);
+    if (!vg_send_msg(vg, &msg, -1)) {
+        cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+        return;
+    }
     vg->pending_cmd = cmd;
     vg->wait_in = g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
                                get_display_info_cb, vg);
@@ -379,7 +391,10 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
 
     assert(vg->wait_in == 0);
 
-    vg_send_msg(vg, &msg, -1);
+    if (!vg_send_msg(vg, &msg, -1)) {
+        cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+        return;
+    }
     vg->pending_cmd = cmd;
     vg->wait_in = g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
                                get_edid_cb, vg);
@@ -736,12 +751,6 @@ vg_set_scanout(VuGpu *g,
 
     scanout = &g->scanout[ss.scanout_id];
 
-    scanout->resource_id = ss.resource_id;
-    scanout->x = ss.r.x;
-    scanout->y = ss.r.y;
-    scanout->width = ss.r.width;
-    scanout->height = ss.r.height;
-
     struct vugbm_buffer *buffer = &res->buffer;
 
     if (vugbm_buffer_can_get_dmabuf_fd(buffer)) {
@@ -761,22 +770,38 @@ vg_set_scanout(VuGpu *g,
             }
         };
 
-        if (vugbm_buffer_get_dmabuf_fd(buffer, &fd)) {
-            vg_send_msg(g, &msg, fd);
-            close(fd);
+        if (!vugbm_buffer_get_dmabuf_fd(buffer, &fd)) {
+            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+            return;
         }
+
+        if (!vg_send_msg(g, &msg, fd)) {
+            close(fd);
+            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+            return;
+        }
+        close(fd);
     } else {
         VhostUserGpuMsg msg = {
             .request = VHOST_USER_GPU_SCANOUT,
             .size = sizeof(VhostUserGpuScanout),
             .payload.scanout = (VhostUserGpuScanout) {
                 .scanout_id = ss.scanout_id,
-                .width = scanout->width,
-                .height = scanout->height
+                .width = ss.r.width,
+                .height = ss.r.height
             }
         };
-        vg_send_msg(g, &msg, -1);
+        if (!vg_send_msg(g, &msg, -1)) {
+            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+            return;
+        }
     }
+
+    scanout->resource_id = ss.resource_id;
+    scanout->x = ss.r.x;
+    scanout->y = ss.r.y;
+    scanout->width = ss.r.width;
+    scanout->height = ss.r.height;
 }
 
 static void
@@ -847,8 +872,12 @@ vg_resource_flush(VuGpu *g,
                     .height = height,
                 }
             };
-            vg_send_msg(g, &vmsg, -1);
-            vg_wait_ok(g);
+            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_ok(g)) {
+                pixman_region_fini(&region);
+                pixman_region_fini(&finalregion);
+                cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+                break;
+            }
         } else {
             size_t bpp =
                 PIXMAN_FORMAT_BPP(pixman_image_get_format(res->image)) / 8;
@@ -885,11 +914,16 @@ vg_resource_flush(VuGpu *g,
                                    0, 0, 0, 0,
                                    width, height);
             pixman_image_unref(img);
-            vg_send_msg(g, msg, -1);
+            if (!vg_send_msg(g, msg, -1)) {
+                cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+            }
             g_free(msg);
         }
         pixman_region_fini(&region);
         pixman_region_fini(&finalregion);
+        if (cmd->error) {
+            break;
+        }
     }
     pixman_region_fini(&flush_region);
 }
@@ -1159,7 +1193,9 @@ set_gpu_protocol_features(VuGpu *g)
         .request = VHOST_USER_GPU_GET_PROTOCOL_FEATURES,
     };
 
-    vg_send_msg(g, &msg, -1);
+    if (!vg_send_msg(g, &msg, -1)) {
+        return;
+    }
     assert(g->wait_in == 0);
     g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
                                protocol_features_cb, g);
diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
index 3242bf13586d..919a43cb72f7 100644
--- a/contrib/vhost-user-gpu/virgl.c
+++ b/contrib/vhost-user-gpu/virgl.c
@@ -120,6 +120,7 @@ virgl_cmd_resource_unref(VuGpu *g,
                 .size = sizeof(VhostUserGpuDMABUFScanout),
                 .payload.dmabuf_scanout.scanout_id = i,
             };
+            /* ignore potential error */
             vg_send_msg(g, &msg, -1);
             g->scanout[i].resource_id = 0;
         }
@@ -439,7 +440,11 @@ virgl_cmd_set_scanout(VuGpu *g,
             msg.size = sizeof(VhostUserGpuDMABUFScanout);
         }
 
-        vg_send_msg(g, &msg, fd);
+        if (!vg_send_msg(g, &msg, fd)) {
+            close(fd);
+            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+            return;
+        }
         close(fd);
     } else {
         VhostUserGpuMsg msg = {
@@ -448,6 +453,7 @@ virgl_cmd_set_scanout(VuGpu *g,
             .payload.dmabuf_scanout.scanout_id = ss.scanout_id,
         };
         g_debug("disable scanout");
+        /* ignore potential error */
         vg_send_msg(g, &msg, -1);
     }
     g->scanout[ss.scanout_id].resource_id = ss.resource_id;
@@ -480,8 +486,10 @@ virgl_cmd_resource_flush(VuGpu *g,
             .payload.update.width = rf.r.width,
             .payload.update.height = rf.r.height
         };
-        vg_send_msg(g, &msg, -1);
-        vg_wait_ok(g);
+        if (!vg_send_msg(g, &msg, -1) || !vg_wait_ok(g)) {
+            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
+            return;
+        }
     }
 }
 
diff --git a/contrib/vhost-user-gpu/vugpu.h b/contrib/vhost-user-gpu/vugpu.h
index 1c2b0ed4fbe8..bfca1e0484ca 100644
--- a/contrib/vhost-user-gpu/vugpu.h
+++ b/contrib/vhost-user-gpu/vugpu.h
@@ -205,9 +205,9 @@ void    vg_cleanup_mapping_iov(VuGpu *g, struct iovec *iov, uint32_t count);
 void    vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
 void    vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
 
-void    vg_wait_ok(VuGpu *g);
+bool    vg_wait_ok(VuGpu *g);
 
-void    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
+bool    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
 
 bool    vg_recv_msg(VuGpu *g, uint32_t expect_req, uint32_t expect_size,
                     gpointer payload);

-- 
2.56.1.663.g77904e546de3


