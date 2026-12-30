Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18541606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SRe2A2NM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqcX-0007sU-75; Wed, 30 Dec 2026 05:09:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqcW-0007sG-I6
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:09:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqcU-0004aJ-TY
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:09:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625362;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zUDHLhqVb235UiiitoyLUU8BZDsUA6GwtLsmJPW/0jc=;
 b=SRe2A2NMpjYEfUeaKw8g9vjzj99CYtFs1jJ36S60aEyFakS1QFhm5ezg7Fz2m6Py9NiJAH
 ti8QcHLK0HNX652bDsx+4xh3UfJTJziftomFLZLhnpXFNx3e9MOuH3z6MxYWh83xVgpn7f
 yClsC4kIDNVqK42iTYR1v2iIrTF1ltY=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-253-tfuK_w1wP6qjHlDulR_nWw-1; Wed,
 30 Dec 2026 10:09:19 +0000
X-MC-Unique: tfuK_w1wP6qjHlDulR_nWw-1
X-Mimecast-MFC-AGG-ID: tfuK_w1wP6qjHlDulR_nWw_1798625358
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C0508195608C; Wed, 30 Dec 2026 10:09:18 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id BA7F0428; Wed, 30 Dec 2026 10:09:17 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:08:47 +0400
Subject: [PATCH v9 04/25] contrib/vhost-user-gpu: handle short reads and
 writes on the frontend socket
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-issue-4848-v9-4-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3189;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=MrXgv7AwsvjL9xO3TiEyY0CKojHE3FYY9t6CXOzBHrk=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg6ccOH3X1cJZAgRalGUkt/7G92kfjGlQkU7
 o/PJyZhVqiJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYOgAKCRDa6OEJdZac
 5fKSEAC1iPUF7msmaFKI3RwcQZXgh93XvD7j7RTBG12is3Ke7XhtTh3oaGxqRLUYFgs18RHGj1z
 bVlhkCjqN0w3k5wQPNAtfVHG5DWJYV6KopGzXyq6A0fFRE2GU73voBvG2OuAU2E7Q5V0MQUbjfT
 PqDAcbc8fkzXpbQumfx4ABGv26UiTqMastHkmyARgrPSr8vVcGZyHCIILEf5rtKecplZ7Rdu6Cd
 1uuOhz/jYfzHSX+cvnbqw7Rgx5pio9N4QsI8y8UhInMhmFd/DgCZ2IGwa5hNeq9BApcPVvi+syH
 3b7ItRK04Fed71UxKu/hpqP2GqyU5/bP/0f+Dneklc4/ET2lx14fAMkdN/vQWdgDy24fvxtCbN1
 uJHyBZbUDf95RL8/iQVoCoNcTIRqdss8LEk6myMZeynRk4UsVDYP/c7cACM1cXkEovcFIn+fh7C
 MSihaWKwG2pVqLkwhtW2S5t7E8DfITyblLPOE3Gow7NEtck2/E5ereyqXsMGYkgBVA4rD0K3yPR
 0n0td9sN7BjBI5soOP5oiTz+0y6mT2ZsbLZaH2HJeKX9YFSEHa0uQ1/oKlkDfHna5JSdH29sMnb
 3OzjSCGRzO+tCyjNKqEYgTJ0tT+q5OaDmDFnrINeY31BGTKDOD2n6h8MmPouOnrddp2+aSpfn26
 N0Cly1RpWgTXQ5A==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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

The GPU socket is a stream socket, so read() and sendmsg() may transfer
less than requested. vg_sock_fd_read() and vg_sock_fd_write() only
warned about it and returned the partial count, which the callers do
not check, leaving the stream out of sync.

A read returning 0 when the frontend closed its end was not reported as
an error either, so vg_recv_msg() went on to parse uninitialized data.

Loop until the whole buffer is transferred, and report EOF as an error.

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 55 ++++++++++++++++++++++++++-------
 1 file changed, 44 insertions(+), 11 deletions(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index 19d6e4eed48e..bdaa21721b42 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -93,17 +93,28 @@ vg_cmd_to_string(int cmd)
     }
 }
 
-static int
+static ssize_t
 vg_sock_fd_read(int sock, void *buf, ssize_t buflen)
 {
-    int ret;
+    ssize_t ret, total = 0;
 
-    do {
-        ret = read(sock, buf, buflen);
-    } while (ret < 0 && (errno == EINTR || errno == EAGAIN));
+    while (total < buflen) {
+        do {
+            ret = read(sock, (char *)buf + total, buflen - total);
+        } while (ret < 0 && (errno == EINTR || errno == EAGAIN));
 
-    g_warn_if_fail(ret == buflen);
-    return ret;
+        if (ret < 0) {
+            g_debug("%s: read: %s", G_STRFUNC, g_strerror(errno));
+            return -1;
+        }
+        if (ret == 0) {
+            g_debug("%s: frontend closed the connection", G_STRFUNC);
+            return -1;
+        }
+        total += ret;
+    }
+
+    return total;
 }
 
 static void
@@ -139,10 +150,10 @@ vg_wait_ok(VuGpu *g)
                                source_wait_cb, g);
 }
 
-static int
+static ssize_t
 vg_sock_fd_write(int sock, const void *buf, ssize_t buflen, int fd)
 {
-    ssize_t ret;
+    ssize_t ret, total;
     struct iovec iov = {
         .iov_base = (void *)buf,
         .iov_len = buflen,
@@ -173,8 +184,30 @@ vg_sock_fd_write(int sock, const void *buf, ssize_t buflen, int fd)
         ret = sendmsg(sock, &msg, MSG_NOSIGNAL);
     } while (ret == -1 && (errno == EINTR || errno == EAGAIN));
 
-    g_warn_if_fail(ret == buflen);
-    return ret;
+    if (ret < 0) {
+        g_debug("%s: sendmsg: %s", G_STRFUNC, g_strerror(errno));
+        return -1;
+    }
+
+    /*
+     * The fd goes with the first byte, send the rest without ancillary
+     * data.
+     */
+    total = ret;
+    while (total < buflen) {
+        do {
+            ret = send(sock, (char *)buf + total, buflen - total,
+                       MSG_NOSIGNAL);
+        } while (ret == -1 && (errno == EINTR || errno == EAGAIN));
+
+        if (ret < 0) {
+            g_debug("%s: send: %s", G_STRFUNC, g_strerror(errno));
+            return -1;
+        }
+        total += ret;
+    }
+
+    return total;
 }
 
 void

-- 
2.56.1.663.g77904e546de3


