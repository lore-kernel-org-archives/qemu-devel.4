Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F82606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bTRS/VOV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtCy-0004J0-Jp; Sat, 02 Jan 2027 02:07:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCQ-0003gs-SB
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCL-0008Ut-Pp
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873596;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3IgjzrNuFogXCIpNYzsklhu3FBMDIYKYNCkP1rkEzzE=;
 b=bTRS/VOV9CbMKIHnWjPPeQykThXbMaycCOEtBOv1YCyUODAjANxKUzBDsbUFFpVjkp3zvf
 u6w8VbvtFlfTK8iYSKIhBcrlcVd04kDEC8BoBc+rb1vVhZLPAztPtt7Aaosh8xazxlH4AC
 +t1rpuGa4AWosqnrB0NWBTA8Oj2Lfkc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-640-l6l2CHrrMdaLkbD5yve7Bw-1; Sat,
 2 Jan 2027 07:06:29 +0000
X-MC-Unique: l6l2CHrrMdaLkbD5yve7Bw-1
X-Mimecast-MFC-AGG-ID: l6l2CHrrMdaLkbD5yve7Bw_1798873583
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C31671956089; Sat,  2 Jan 2027 07:06:23 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 13290300517F; Sat,  2 Jan 2027 07:06:22 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:32 +0400
Subject: [PATCH v10 14/26] hw/display/vhost-user-gpu: reply to undersized
 requests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-14-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3509;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=S+a5RMswqMaxK2ursIhLmmrUBw0g+8q1Yy8BPFh4Kos=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG8L4daOTu9f07T0qI2wZPXnmeZHA/MUnuoY
 l61DsmWOWmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvAAKCRDa6OEJdZac
 5b7jD/sFbsO9GKOBwR6P/mg7OL7dQdF29ZF4dGwTIjgk5u2b2ZRKTWqqXz9zB0KMMmeZ+nnQedH
 cukGRFJIPwck4SK9phTqM5raxt+fcAlTyMggPYYQHpXlO1tVH4IfkaEfmHUXIZ9B4p/YjSky321
 hJWLpvHtPaF4cHChQt+yWaZZBWoXhXqqSZrRNMHIt4wqUmWBgOApUmjcwGd+lxyOncG2rk5W9qX
 2SovdIjk3R4MWmLnT3eZfx54UjchzRuHOej8ynNmEqDAwqyTj8jAzcQof0D6Yfxy1zyKpg2IXDj
 7JRetVfz9IVh8NulQbsjEbugKzm4DxHq3Evs57fZFEZ4Wu9ttbi4yJxd4iP8J9Vi6IiYDsaIs6J
 B0F5SgVl9QplTP3E1MbAhrbtKXk7O9EXhNdXuKMYw8x70xxl8vpFOKcpHampsHp8/wr24uXvSMr
 z1F3mZw2pv9QTwcSki5R+DPPaPNDXLGh+9SQv0tjGtDeupCumBIdYZ/GH3tf5PopaiIQ3jXIQdx
 mwZ4xJopOJPtl2MO6rHeS8COOx0QuSqim+io+rtqAlL9oLDI0MYZYjse+DmoQu+YomzHEZK0yy3
 Mb/03NFOYMBHFo9+/hvLSrANsX2E0YAa1lZynZ/Nrmr4EWTxKb2ooI9xxNNgaxzBZI4nAAeyM/l
 JjdwoVd9UBCzNJA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reply to undersized GET_EDID and DMABUF_UPDATE requests instead of
dropping them. The back-end may wait for these replies, and the
protocol requires a reply even when the request is invalid.

Reported-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 49 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 12 deletions(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 27c58de8619b..d307dd3ea375 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -192,6 +192,24 @@ vhost_user_gpu_unblock(VhostUserGPU *g)
     vhost_user_gpu_send_msg(g, &msg);
 }
 
+static void
+vhost_user_gpu_edid_reply(VhostUserGPU *g, uint32_t type, uint32_t scanout_id)
+{
+    struct virtio_gpu_resp_edid resp = {};
+    VhostUserGpuMsg reply = {
+        .request = VHOST_USER_GPU_GET_EDID,
+        .flags = VHOST_USER_GPU_MSG_FLAG_REPLY,
+        .size = sizeof(reply.payload.resp_edid),
+    };
+
+    resp.hdr.type = type;
+    if (type == VIRTIO_GPU_RESP_OK_EDID) {
+        virtio_gpu_base_generate_edid(VIRTIO_GPU_BASE(g), scanout_id, &resp);
+    }
+    memcpy(&reply.payload.resp_edid, &resp, sizeof(resp));
+    vhost_user_gpu_send_msg(g, &reply);
+}
+
 static void
 vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
 {
@@ -233,23 +251,16 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
     }
     case VHOST_USER_GPU_GET_EDID: {
         VhostUserGpuEdidRequest *m = &msg->payload.edid_req;
-        struct virtio_gpu_resp_edid resp = { {} };
-        VhostUserGpuMsg reply = {
-            .request = msg->request,
-            .flags = VHOST_USER_GPU_MSG_FLAG_REPLY,
-            .size = sizeof(reply.payload.resp_edid),
-        };
 
         if (m->scanout_id >= g->parent_obj.conf.max_outputs) {
             /* the back-end waits for a reply */
-            resp.hdr.type = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+            vhost_user_gpu_edid_reply(g,
+                                      VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER,
+                                      0);
         } else {
-            resp.hdr.type = VIRTIO_GPU_RESP_OK_EDID;
-            virtio_gpu_base_generate_edid(VIRTIO_GPU_BASE(g), m->scanout_id,
-                                          &resp);
+            vhost_user_gpu_edid_reply(g, VIRTIO_GPU_RESP_OK_EDID,
+                                      m->scanout_id);
         }
-        memcpy(&reply.payload.resp_edid, &resp, sizeof(resp));
-        vhost_user_gpu_send_msg(g, &reply);
         break;
     }
     case VHOST_USER_GPU_SCANOUT: {
@@ -431,6 +442,20 @@ vhost_user_gpu_chr_read(void *opaque)
 
     if (size < vhost_user_gpu_min_payload_size(request)) {
         error_report("vhost-user-gpu: message %d payload too small", request);
+
+        /* the back-end may be waiting for a reply */
+        switch (request) {
+        case VHOST_USER_GPU_GET_EDID:
+            vhost_user_gpu_edid_reply(g,
+                                      VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER,
+                                      0);
+            break;
+        case VHOST_USER_GPU_DMABUF_UPDATE:
+            vhost_user_gpu_unblock(g);
+            break;
+        default:
+            break;
+        }
         goto end;
     }
 

-- 
2.56.1.663.g77904e546de3


