Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D181B606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=dtiahcPM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi8V4-0000Ay-5c; Mon, 28 Dec 2026 06:02:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <f17ffe604799d0a77bec611a456450e118682de8@kylie.crudebyte.com>)
 id 1xi8V3-0000AV-1H
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 06:02:45 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <f17ffe604799d0a77bec611a456450e118682de8@kylie.crudebyte.com>)
 id 1xi8V1-00014x-IO
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 06:02:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=18F2W5ME0zFb3bH0J039JTK0XPVsynHKnnEfXbgYCT8=; b=dtiah
 cPMuAUnlOlmfhsuzEiJsyppDdPKgnmFOHqnkVKM4rp5M98DBO8PpFngxx2WskyVbcW6pTl0lm4/2d
 kvzbb4fvbOyhR9BgXNaTVpdUUAsgu6TEGLUod6fUNfdIWY/43uJZzk65++SWUH4Sf64/8J3eGT+el
 XQqf8WiLErIBG/sxhtHg8AZz7bEiB884kGBTz9g2vIMJZxPW3a0GVnJhOHKrRh8gk3uTcLLwKIAEJ
 Y0FzlIYCGpuddzmii7vXfwuZXmgzC5l5YaD0w3dUtmQOfoSzQ+xjIL+yKv5qySxy7jJICpTFLOI4n
 CfpLEWpKxF/0WkFd0gFxQVU/7BktN0WT1MkU78mYtHpzB49TA/oHQLgF6RjPJpDc+dXC+9j/w88vP
 /KWVXf0tx4l0nkTfHMjl2/Vhex2oEE+rnR7k1PZS4vT4FSKBpSdyk2++/9JmqXzlwIPIKRagvZg1h
 l2MiY9DPX7G8e8lyvSY3b47aTakw54+HReoS0hkfQv7PhXv+IC/voZJIk6Zfr1Yv04QQeL/vsYwBW
 QLXxtKl8/+xjwIJ3a6SBXTtiR3DomlEe/Q7h+cmgPXPFe9HEQY4sdGQrfPM+gQyS5uIUFjCqSLExb
 +GUT5s1AmfO8dmTViG8K7giyW7oMOqtYtiszaGDHF5bEQyX0ROCJzqwEgJrJJk=;
Message-ID: <f17ffe604799d0a77bec611a456450e118682de8.1798454312.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798454312.git.qemu_oss@crudebyte.com>
References: <cover.1798454312.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Mon, 28 Dec 2026 11:33:28 +0100
Subject: [PATCH v3 6/8] tests/9p-client: move struct P9Hdr into the client
 header file
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=f17ffe604799d0a77bec611a456450e118682de8@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Move the struct P9Hdr declaration from virtio-9p-client.c into
virtio-9p-client.h, so that test cases can make use of it as well.

This is a preparatory patch, the P9Hdr struct will be used by the
subsequently added function which provides a popped response's 9p
header to the caller of the function.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio-9p-client.c | 6 ------
 tests/qtest/libqos/virtio-9p-client.h | 7 +++++++
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/tests/qtest/libqos/virtio-9p-client.c b/tests/qtest/libqos/virtio-9p-client.c
index 6a8c442da6..6fad275c96 100644
--- a/tests/qtest/libqos/virtio-9p-client.c
+++ b/tests/qtest/libqos/virtio-9p-client.c
@@ -181,12 +181,6 @@ void v9fs_string_read(P9Req *req, uint16_t *len, char **string)
     }
 }
 
-typedef struct {
-    uint32_t size;
-    uint8_t id;
-    uint16_t tag;
-} QEMU_PACKED P9Hdr;
-
 P9Req *v9fs_req_init(QVirtio9P *v9p, uint32_t size, uint8_t id,
                      uint16_t tag)
 {
diff --git a/tests/qtest/libqos/virtio-9p-client.h b/tests/qtest/libqos/virtio-9p-client.h
index d0725c1915..28dec08d85 100644
--- a/tests/qtest/libqos/virtio-9p-client.h
+++ b/tests/qtest/libqos/virtio-9p-client.h
@@ -24,6 +24,13 @@
 /* Max size of a T-message or R-message */
 #define P9_MAX_SIZE (32 * 1024)
 
+/* size[4] id[1] tag[2] */
+typedef struct {
+    uint32_t size;
+    uint8_t id;
+    uint16_t tag;
+} QEMU_PACKED P9Hdr;
+
 typedef struct {
     QTestState *qts;
     QVirtio9P *v9p;
-- 
2.47.3


