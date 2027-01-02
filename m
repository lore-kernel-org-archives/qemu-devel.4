Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C300606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DsXqvmV4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtD4-0004ZH-43; Sat, 02 Jan 2027 02:07:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCS-0003n5-Lp
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCN-0000KE-FL
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873600;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zvyAY1ETtYWRSc7ouh745NuPZRUioG8qwxPWDnV9jbk=;
 b=DsXqvmV4SQARwvrRS7wEAZUhx4nFHCcySb8s9smHkjirO0h5caRJtgokLvJt2L0lBFNw1Z
 +hDGMmm7aaTrWc/BxyydZ2DA0wpbwW5UugobqMkLzbdmaaDUjDbuld/WXki9hnWqYEiITV
 jioDq15lXpCb2TV1Jpe5dYaSOTzun0U=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-645-ODiblgpnMU6PHUxB14cxyg-1; Sat,
 2 Jan 2027 07:06:34 +0000
X-MC-Unique: ODiblgpnMU6PHUxB14cxyg-1
X-Mimecast-MFC-AGG-ID: ODiblgpnMU6PHUxB14cxyg_1798873593
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 87F671800618; Sat,  2 Jan 2027 07:06:33 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2096B180064F; Sat,  2 Jan 2027 07:06:31 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:35 +0400
Subject: [PATCH v10 17/26] hw/display/vhost-user-gpu: handle display socket EOF
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-17-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2779;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=4O9WqiKB++E0rYjgNlf0QAFzaInL8AElLysOkDpg4Yw=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG94BQLPWK38owvAxS1CqmTaJ2tgzVnl//1K
 Ij6npjpwvuJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvQAKCRDa6OEJdZac
 5bVFD/93NHTjHMyzq4fENxASq3GUu1cpmpCR9Qs4UYZwOiey2/3tNArSsl/nVbuS+rjlwjrj5UV
 BOjBUbrAtxauXNXzaQBEpYQkXTnYnGzf217vX4tIoVupLiVD9wJZy20xu/N9pbZqGobfJSrzrah
 l0sv/zu5ZSTNM0+jL9A/QOnqcyuVHQpiD8QdnLG2PBsyhpDtCZH3FTTmFpr7HsMEEmLO7fRCdig
 mYaCcPBCUJCcztTH+Uh4hjQsMyib+go66cmVtR/HuD144h8pVUM2CTQz3rkKLam5cjrj52LoGJ7
 I2wsqiP7UxKB7l0f9obnbE2MRIFSipFEqmAKTkQ6BueGzrkDb+H0Xn2Azq8yR2T5nNK6UNuBJfP
 Sebkam28rSceJ3jetM4Dw9fTU+aNpfs2AhSGybqw3eqfX6t1FvClhrjEup/19uxqyXCU1epkigx
 sCLgbXhm1a1COFSyLQzWQcWXF67g1VMcGxQiCTJ09azai364qQyL3wuIXDGtCXlsco11Qt3/cz4
 i2ao3gMpBeDNYs5TtYWoLEF/eY8+Q8G2Ub5q0p5mUl2kXKqN9N6FWoODsMPKbkGrfT3HJ9xY9mO
 zLtI+a+4hpVO0iseJIUbyYwiA7OosO0wTzyY132uqixiKX7oBuvH/8r9mZdT6kcIH5aNJRmm+o4
 TpgbRvKZdEm26hw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The socket chardev closes its fd on EOF, but vhost_gpu_fd is left
pointing to it. The next DRIVER_OK then sees a display socket and skips
creating a replacement.

Watch the chardev close event to drop the fd handler, reset
vhost_gpu_fd, and clear backend_blocked so a pending DMABUF_UPDATE
acknowledgement cannot be sent on a replacement socket. Release the
closed chardev before setting up a new socket.

Reported-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 80a5ec61a630..f37ff170e862 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -483,6 +483,21 @@ vhost_user_gpu_update_blocked(VhostUserGPU *g, bool blocked)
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
+    /* a pending DMABUF_UPDATE must not go to the next socket */
+    g->backend_blocked = false;
+}
+
 static void
 vhost_user_gpu_gl_flushed(VirtIOGPUBase *b)
 {
@@ -502,6 +517,9 @@ vhost_user_gpu_do_set_socket(VhostUserGPU *g, Error **errp)
     Chardev *chr;
     int sv[2];
 
+    /* the frontend may have closed the previous socket */
+    qemu_chr_fe_deinit(&g->vhost_chr, true);
+
     if (qemu_socketpair(PF_UNIX, SOCK_STREAM, 0, sv) == -1) {
         error_setg_errno(errp, errno, "socketpair() failed");
         return false;
@@ -515,6 +533,8 @@ vhost_user_gpu_do_set_socket(VhostUserGPU *g, Error **errp)
     if (!qemu_chr_fe_init(&g->vhost_chr, chr, errp)) {
         goto err;
     }
+    qemu_chr_fe_set_handlers(&g->vhost_chr, NULL, NULL,
+                             vhost_user_gpu_chr_event, NULL, g, NULL, true);
     if (vhost_user_gpu_set_socket(&g->vhost->dev, sv[1]) < 0) {
         error_setg(errp, "Failed to set vhost-user-gpu socket");
         qemu_chr_fe_deinit(&g->vhost_chr, false);
@@ -600,7 +620,8 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8_t val)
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


