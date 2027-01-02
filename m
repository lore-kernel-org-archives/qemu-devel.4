Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350F8606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eCQb6dTG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtBy-0003Uh-KL; Sat, 02 Jan 2027 02:06:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtBh-0003SE-OL
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtBe-0005sb-JC
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873557;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zUDHLhqVb235UiiitoyLUU8BZDsUA6GwtLsmJPW/0jc=;
 b=eCQb6dTGPy2H1522cIx+AKut+LVxpxgGdueukae7LzXu1IGZs0YKRBzgKl0kCVoCJh9Qiv
 WzwvnJ5kxSu0/txzVjtgA1HmgvaoT45Rk9ToZtSng7ywamR4lMz8lwkxeDaaI2D+3iv3CY
 yemhxNTFJ2mB4kA/aUzmWzv55KyxJYI=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-180-vNG5ES0DM1WhJB7N-2wKug-1; Sat,
 2 Jan 2027 07:05:52 +0000
X-MC-Unique: vNG5ES0DM1WhJB7N-2wKug-1
X-Mimecast-MFC-AGG-ID: vNG5ES0DM1WhJB7N-2wKug_1798873551
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 78625180063A; Sat,  2 Jan 2027 07:05:51 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 41D4D1956086; Sat,  2 Jan 2027 07:05:49 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:22 +0400
Subject: [PATCH v10 04/26] contrib/vhost-user-gpu: handle short reads and
 writes on the frontend socket
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-4-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3189;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=MrXgv7AwsvjL9xO3TiEyY0CKojHE3FYY9t6CXOzBHrk=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG7xCBYiQsGwh5XEmT0h3i5zziLVIDw00xY5
 C985SJyvKCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihuwAKCRDa6OEJdZac
 5V9sD/9olQVkwUoRRMIMuNPpyQHT9ES9BDU0RZtHoRXQVw+Jjg2m/qsBnkGaQm75ZXUvtdmW4Lu
 gtVz1yYT3/8vI1rJBBMm9hWeAndZvgpJ7h8pWe04A4p6zsV0PsiprUoDgFRKc0KyDgYHsoA10B2
 74snuLsX6kPOhDJM+tQ5KlodoqxVWeeRea+5BbkvHVgb8K4ofKJldC+ZJWfPEIwlG9icgAKe4b6
 NlTZFnSoaxJU6SosA404Luxn5NeriGG125NdRHn10yxDPTJpVN4Sk8nASWf+BiquIp91o8DK/oa
 b2NrDXJH5lSmN1QBT3zn6xQucAuFXcmwbYGdoFfqCeeTZw1peR078L9Q6XnwDOYl9iTDquy7yVg
 Cc4Vd2PYgdKbcySWU9rU6+wS3PnspLpnq3f2NW6OnFVBI4sYu8gFFdSVkjN+5/AKMbCITYNuuVT
 9eIINrXW8tTOw9nRfIbIu7JtTyoXG0zubMroRplEXo497/hHJySDiuVmjmAYMAUw82LnUIiWQuY
 FpNEbYiSfKn/batD9xj+whi1+DTMdteHt4E+Y+JJF6pRbyc9FvBMw8u1HvWKskU8A3Ucevb901k
 cvMDF6d/pG8/+XilnGw4XJWUHB/58xCAtcveIWprJ29zNPQE1chweq/kzkd029SNOgWhI7Vf1Eg
 5uLCP++RodbHXLQ==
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


