Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F504606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=hFsJ+atI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJQI-0000pX-SS; Wed, 23 Dec 2026 05:18:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <66c854c2ba13c743feb8fb8faf5a87720524be8d@kylie.crudebyte.com>)
 id 1xgJQ9-0000iM-Eq
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:18:10 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <66c854c2ba13c743feb8fb8faf5a87720524be8d@kylie.crudebyte.com>)
 id 1xgJQ7-0006cs-3X
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:18:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=05PxN6mzqOZC6s9C+IYQCPojn2u6BdL+o2uVuDm8MCY=; b=hFsJ+
 atIDGYrhG2upW2rJdQI7Kj1bE/0omadwHhT7d7omQOL/dF6uBmpwPcf8+qwPMPA06kT/KqsYcSJIB
 MVRFAAOcSh07HUK4QTSR57K7AYPda0roEiAyxv4NnAGcJEMkN/258Wxny1TkrmHmOsyLOrbqeKwuk
 LduOhm/85tJ1SwtqzT+gmpmP3c/dFmJZe1jBWqu4U2mDrCo8DJXtka8ssriSmaSvQz8SJw0JnTeav
 o4tNe4f9FlBWRjPe0qqJlVmERHY80WNm5gB7SbRIB1/m4efAwgwJf6SehjYuE5QXrZ5hHQiBkEg5y
 9be12XGdCgpRWlHVgWbPEMAQoX+JgCjrMIFN8dB7RbHKfLlZn3jD1a56ACEMaexCt4JYi62hVzMPj
 /VB9PvmjhGDnphYs01nOQYtBKlf+t2YswmLiAEwww7XlU2fzCJQeznfp8DTx7NtQUvl0xxCBRwjE1
 1UNXYtz7QchZ1dQ5/QgS7tH+RSdpL5lpM3Emru2wKtI+u5Wxr3Mt3Vwit2awSAqWQ1zspVbwSGtoO
 q6sxX+3c6rsExfIWlmWKx8BD36/QkeqFSZdfJG4AI3GE8k2o7q3nbvbcSZhTKXFLBtkegkinqM+b8
 X15FNVXqAvpfw9+sh0Iu127IL0in5VmskUiCV7WUSKwjh4d/4acwgBKQCUhhqA=;
Message-ID: <66c854c2ba13c743feb8fb8faf5a87720524be8d.1798020584.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798020584.git.qemu_oss@crudebyte.com>
References: <cover.1798020584.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Wed, 23 Dec 2026 11:09:44 +0100
Subject: [PULL 6/8] tests/9p-client: move struct P9Hdr into the client header
 file
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
 Richard Henderson <richard.henderson@linaro.org>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=66c854c2ba13c743feb8fb8faf5a87720524be8d@kylie.crudebyte.com;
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

Link: https://lore.kernel.org/qemu-devel/baa5cd66e0b792641e1754f02c5a8cc4bd1bd43f.1796153898.git.qemu_oss@crudebyte.com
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


