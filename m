Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE9A606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dlSoxzLP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqd9-0008IK-Cw; Wed, 30 Dec 2026 05:10:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqd3-0007yD-45
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:09:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqd1-0000qc-KH
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:09:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625395;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3IgjzrNuFogXCIpNYzsklhu3FBMDIYKYNCkP1rkEzzE=;
 b=dlSoxzLP0Rr6iujTvdKJJ6JZFN4pQEBy6654ytwyoB7FWDHpImFGiEOXZKzuI9jI/qdVaP
 uFFOQTuY3n7HU5lvZ7dO8DYSPtfT3CtSNM07c8a9NJiVcuPWFxMkakN94TUyMAo+QMWBOI
 iNgbpF4RO1wzFPQt26DOvi7EaZpDjKY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-304-nIZPMGjiMbWLN7f_bmyi-w-1; Wed,
 30 Dec 2026 10:09:52 +0000
X-MC-Unique: nIZPMGjiMbWLN7f_bmyi-w-1
X-Mimecast-MFC-AGG-ID: nIZPMGjiMbWLN7f_bmyi-w_1798625391
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 409971956057; Wed, 30 Dec 2026 10:09:51 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 74AA61800865; Wed, 30 Dec 2026 10:09:50 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:08:57 +0400
Subject: [PATCH v9 14/25] hw/display/vhost-user-gpu: reply to undersized
 requests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-issue-4848-v9-14-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3509;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=S+a5RMswqMaxK2ursIhLmmrUBw0g+8q1Yy8BPFh4Kos=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg7vgLV+Gq4OVUKdtg/SMBlFOc03QF7CA8ef
 ZMZknK9zDuJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYOwAKCRDa6OEJdZac
 5WdDD/4g/qa8sbKlcaob+R1BTqMjKb+F36aAfsAXaLr7mTIaI7VBpF0uEiV8EbNL/Y47qJay2t/
 C2feeqmiT2Z8kFT/YqY2+l9YN304xR88CCGisk1Js/PXFGvRrC0oHckS6A+p354DDBvolvhzp0m
 xfDYeOP1bqd6op2iVSufgv0MYVWL/cXGCjQh4nxxXh0QcJPEQk1KYNqwC3yjl+xlhP/JFeFHkdJ
 tkQlLjVkyM4jsHawAx5o1awJu6ir3ka8pcVSyu7hJNwSTE3PJ+1LiH+W2ufYnXx6rWHiNJQR51j
 804MmIJX51Fapok+hXrO2sBXJHPU69R3aaBFButGxwQwBRRcnf7+EyWoQe82MDKKZh0nfpFyFlx
 wx0ci9DWkYVS9n49X1Gkq5PpWWupDHAdqL2+kkStV9b/1d2JEWl2hnQyEpRay9XejJ/8HtPNArz
 Gr9KoxKRUDTwc7+L2SCjBAku/mr6AKQi2MRv7lbF23z61t04Su0gaGzaf2PXAYsxunTuAH/2d7W
 EWE1Lkpgq4UIo1vLXgot459DhtzGN+YwTTs7C7kc83BKwgwDo6rBUrrz4alRNJK3ewV2nptbYQG
 u4l2yTOmaVWN3WU9lzIuhT0XJShH+u7LcwGRi9eqx0Qg7MT50BBANEJtpnW+wz75HmXXnRWAk25
 CywW4wQHjVUkXIw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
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


