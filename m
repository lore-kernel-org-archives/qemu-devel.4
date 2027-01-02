Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7E5606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PG6mftD1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtDW-0006Jg-LT; Sat, 02 Jan 2027 02:07:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCm-00046Y-Et
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:07:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCj-0002J5-VX
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:07:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873625;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xaEMTcZYECGLgd3/fZqX0V5QepEbU2h2Xwrp70aEyOY=;
 b=PG6mftD1RNEv9ioIkMxbfPUsQFleGz7InF1XK1FHaMqe1YqZK8mM1Ktcp+NBL2AvRyHsBy
 ZRhgt3bZVtokJZDu0qJD+q7UblXli3X5WHBNfchAf9e13O5uw2F/yAzHuCnNx6OfL+7Zvn
 MMWLtlJUV/0RRT/psN9aOnbbeC9FQZQ=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-494-v6kIMvUqMSWsE5jmvZit2A-1; Sat,
 2 Jan 2027 07:07:03 +0000
X-MC-Unique: v6kIMvUqMSWsE5jmvZit2A-1
X-Mimecast-MFC-AGG-ID: v6kIMvUqMSWsE5jmvZit2A_1798873622
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1450218005A2; Sat,  2 Jan 2027 07:07:02 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5724A2F2; Sat,  2 Jan 2027 07:07:01 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:44 +0400
Subject: [PATCH v10 26/26] hw/display/vhost-user-gpu: write complete
 replies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-26-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1347;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=MqSNMJngXw8t/56ryfa+G3uDWsDBlNnBNLvvZ9cO2DE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG9qO+Y4ug9Nc5jNi6FfBUhrdWcxhMT8uakl
 d8V2+VEOxOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvQAKCRDa6OEJdZac
 5dDAEACsMTN6+8n8AjrmgwdjRA89EZIgkdg0DGYjCHq/SF5pljaIT7kQGhPXfGviOwY9Auzv9Re
 8i1ODhybM5R48fNePfE49cwglCsS8ZKSJBNFLWoq8jmy93v1B+eoaNDi6XUb7Vbndniw+x5ePZ5
 idL1NcA0SGx85axiu8+5sLeJFxIctDCoHUaXzOz7q+rFsqQRrALi2jtfHl8dLXAqVVxUWnQJUzQ
 AioAJ7ipZ5gvX6PwK8T6G6z+/DzSgJWIIkRXZeDa5LnY793vXynzs3GZ68BINvVquWdmJ+X0nwT
 WT9oVBdeDbWg7RQqAmI660cKKr/+Krg1UtHPlZw9e67kUdWo7zZZO1hIJRNHz2Kmoer6PKP2NO5
 rIG41FHIRcCBfi103ePwsJ8uGCi+9hwlsDimB4qRs3M0zECNlt+oD4Ij0fU8IufDGYYhmhYZq/Z
 RO/hcLBsHgewVLKCUK7fyc1Bzkk5c46j1I0s3t4YhlcZPNCM4myP0deQ5qrg18e7G5lGpvk8dZC
 238WMDE76o9vFmUyCgAH7vMhw7xTVEqolvjVVR7XsXC+YymJwtJbywFZmV+MaQINGZ7VwHh+x2Q
 vXGUHyJB30Z5p84VPrBAtTsIitF/eNBd4MjYtaq5gimz5PTEVfgo7f+5f6k7ktOuzmUPMXxVyLR
 AzIDQAQEvckTy6A==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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

vhost_user_gpu_send_msg() uses a nonblocking write and ignores short
writes. If the socket is under pressure, a reply can be truncated and
leave the backend waiting for the rest of the message.

Use qemu_chr_fe_write_all(), and report the failure if the complete
reply could not be written.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 0e92bb870c0d..99e42cd4bbcf 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -179,8 +179,14 @@ vhost_user_gpu_handle_cursor(VhostUserGPU *g, VhostUserGpuMsg *msg)
 static void
 vhost_user_gpu_send_msg(VhostUserGPU *g, const VhostUserGpuMsg *msg)
 {
-    qemu_chr_fe_write(&g->vhost_chr, (uint8_t *)msg,
-                      VHOST_USER_GPU_HDR_SIZE + msg->size);
+    int len = VHOST_USER_GPU_HDR_SIZE + msg->size;
+    int ret;
+
+    ret = qemu_chr_fe_write_all(&g->vhost_chr, (uint8_t *)msg, len);
+    if (ret != len) {
+        error_report("vhost-user-gpu: failed to write message: %d/%d",
+                     ret, len);
+    }
 }
 
 static void

-- 
2.56.1.663.g77904e546de3


