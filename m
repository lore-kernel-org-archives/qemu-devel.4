Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EB7606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XoiIaBxu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqdN-0000CP-LS; Wed, 30 Dec 2026 05:10:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdM-00008f-8U
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdK-0002rv-Cx
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625407;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=SmbDCPjjemtyqD2GyPFPkSZxDdBuiL6xskaaxOQwk+k=;
 b=XoiIaBxuZOJRi06KkLFqTKebtYCfVisB7zvZGkVMy/uNZ3gWLtv09hYiQqLgSX/1RjM/4G
 JD/gMJqVFvVvR2v801SeS+VWtQyJAzf1XCQtH8GTqeaKQ5Z24T4scrCO+bsVavJJ+oB58U
 ZlTLEcuglj3dvTPtExtVEfEP9d7hMOk=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-539-l15ErpVJMxOm5U1LwF0eMg-1; Wed,
 30 Dec 2026 10:10:01 +0000
X-MC-Unique: l15ErpVJMxOm5U1LwF0eMg-1
X-Mimecast-MFC-AGG-ID: l15ErpVJMxOm5U1LwF0eMg_1798625400
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 352E219560A2; Wed, 30 Dec 2026 10:10:00 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7FB871956086; Wed, 30 Dec 2026 10:09:59 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:09:00 +0400
Subject: [PATCH v9 17/25] hw/display/vhost-user-gpu: handle display socket EOF
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-issue-4848-v9-17-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2573;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=9eQn+i7CS/4OM4copJzCg31mVvCYVEr6jeFUmrQkwm8=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg7cCVUlbLEFXMk7PgHxuNx3fynYR6rH08rb
 l5DJE3tXlCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYOwAKCRDa6OEJdZac
 5XFkEACA7zLw3II9w7abrfCDj+FlLKRt2f1Bc8vt3iHG/DfmlhHQcAIl80MFKzTh15LDksCwRmx
 /OjdWeUboxXXByZ/VlarscyOyD75T8HhK5sSroNTksD9e0HKPk00FTPHs93bKfAx/9L72ZUe+3+
 do9yZ4c1WYWV90BUF9cXzozCokpogvgI7SX+HACq1tditraShJQDtMhX6GKSyNZ1DhTdRIgJp6x
 ZVBuWTnmi5m15xnDBx/S2hnoVfK+SDJVIW00FB4S8RGK9iaEVwIpeUsryuJgKKVf/P4p4twumuz
 Pp9aglbbhZqjhXNuoXfz6WQztSdOBFShyqzqPF5IHfS9j/ZWSA87dF8vmyL+LXHWRIgSsyhxE7w
 w6icvm5eb6fFxIwJF64T4TiGm5iT70wPsgGBMzAN4gIJfL17Gk+IjgcxzP+1iXZ//utdrHVCQAX
 OUNF0cASSCOES5aUnXNG4SDUOOHky/IF2ZZL61WreqjaHuOUxYT5bwYRYMApbeEyra8cNWkJNfi
 aqaw4jlfv6t3s1fRBma1TFJ1svTaf9EclXoquHCyo/Zc1GBRtqx8cj6DYA23dDatkZIqGqm6r8u
 j+v6FCCRc9rhzOc9tKo4jYngbKNL9YtGY5Y9xawsrCEt8SXKN1IDwfSRqtVSpM/jz1mfYqaDe82
 wZL/IjURaEAr6Jg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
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

The socket chardev closes its fd on EOF, but vhost_gpu_fd is left
pointing to it. The next DRIVER_OK then sees a display socket and skips
creating a replacement.

Watch the chardev close event to drop the fd handler and reset
vhost_gpu_fd, and release the closed chardev before setting up a new
socket.

Reported-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 80a5ec61a630..b0936a54f05e 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -483,6 +483,19 @@ vhost_user_gpu_update_blocked(VhostUserGPU *g, bool blocked)
                         blocked ? NULL : vhost_user_gpu_chr_read, NULL, g);
 }
 
+static void
+vhost_user_gpu_chr_event(void *opaque, QEMUChrEvent event)
+{
+    VhostUserGPU *g = opaque;
+
+    if (event != CHR_EVENT_CLOSED) {
+        return;
+    }
+
+    vhost_user_gpu_update_blocked(g, true);
+    g->vhost_gpu_fd = -1;
+}
+
 static void
 vhost_user_gpu_gl_flushed(VirtIOGPUBase *b)
 {
@@ -502,6 +515,9 @@ vhost_user_gpu_do_set_socket(VhostUserGPU *g, Error **errp)
     Chardev *chr;
     int sv[2];
 
+    /* the frontend may have closed the previous socket */
+    qemu_chr_fe_deinit(&g->vhost_chr, true);
+
     if (qemu_socketpair(PF_UNIX, SOCK_STREAM, 0, sv) == -1) {
         error_setg_errno(errp, errno, "socketpair() failed");
         return false;
@@ -515,6 +531,8 @@ vhost_user_gpu_do_set_socket(VhostUserGPU *g, Error **errp)
     if (!qemu_chr_fe_init(&g->vhost_chr, chr, errp)) {
         goto err;
     }
+    qemu_chr_fe_set_handlers(&g->vhost_chr, NULL, NULL,
+                             vhost_user_gpu_chr_event, NULL, g, NULL, true);
     if (vhost_user_gpu_set_socket(&g->vhost->dev, sv[1]) < 0) {
         error_setg(errp, "Failed to set vhost-user-gpu socket");
         qemu_chr_fe_deinit(&g->vhost_chr, false);
@@ -600,7 +618,8 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8_t val)
         int ret;
 
         /* unblock any wait and stop processing */
-        if (g->vhost_gpu_fd != -1) {
+        if (g->vhost_gpu_fd != -1 ||
+            qemu_chr_fe_backend_connected(&g->vhost_chr)) {
             vhost_user_gpu_update_blocked(g, true);
             qemu_chr_fe_deinit(&g->vhost_chr, true);
             g->vhost_gpu_fd = -1;

-- 
2.56.1.663.g77904e546de3


