Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFFF606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=IrmxD1ks
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjj3B-00051M-Eu; Fri, 01 Jan 2027 15:16:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <9b0c9185009c9a95e6fa66a75d02f1d2adc8a015@kylie.crudebyte.com>)
 id 1xjj32-00050d-3N
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:24 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <9b0c9185009c9a95e6fa66a75d02f1d2adc8a015@kylie.crudebyte.com>)
 id 1xjj30-00016i-LF
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=wkGzKPPkKO4ztvd5wmUh2PFI1WRQJ2rWrmhaEuYcrzg=; b=IrmxD
 1ksnrYbNMzygpxfTltEMBqJzDhh61sSYYnBPtOCYjtwKqQgkZVmZ+bUeFKRG5nRsAKZnMO/6DZjvu
 2SHEJDW7F6hdcjRfh8bNOqnFYntoXf5AbipajPsN0Qt/K/8dI4mTxIV0fscXRo5qjLUp9jVKZeg8M
 6XGsi9x/zOteYi06sMeYabhOt0MopWh10BXWsXbgYol3EpWxncFQ6b/dVkqPpeX0w7VfJ21jvRtGk
 l/m7HWTcre0zKEhvIMEzb3fJWBhds6p88/Fs6c26NhTyjMHAnYai5QxznVbkMETJlM8Kx3YGBlndM
 JAgFwPSjJtLfH2vjnACCrs+MRHPqA+3ZIIVfbHdOCXvm77OelkSvBx95WgQDGF0eGqPiVINw6SAlA
 B4F4//2YNa5xBUou0uAuCFW/w8uChYR8SDGspGQqPNDK/gLawyoLl6OCt+5WcrZGc8VvhlqW6owxk
 UdHV4MtUAHjyks7qls/wRO0WjQSEC0r5Po/zxvCsdj1X3J9Zj35wj2vXPcfwyeab0ZRui5kLB0ikV
 GDsfXpJYB+AFmSJZ7ogEZorWVtGLTDVbkPhtotK/BxjjsEJ7FcQPxLuoXd7QJ2bZ/Lgbtz8gk7Hkf
 fQ9Iuw5lQT24CcMJOP1gk3SWgYCpC3iK7bYl6boPiGl8prFTQDa7+Yld8FM7ZQ=;
Message-ID: <9b0c9185009c9a95e6fa66a75d02f1d2adc8a015.1798833218.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798833218.git.qemu_oss@crudebyte.com>
References: <cover.1798833218.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Fri, 1 Jan 2027 20:50:52 +0100
Subject: [PATCH v4 06/13] tests/9p-client: move struct P9Hdr into the client
 header file
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
    Abdul Wahid Khan <wahidzk0091@gmail.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=9b0c9185009c9a95e6fa66a75d02f1d2adc8a015@kylie.crudebyte.com;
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
index 1e2e6bc674..6512e55dea 100644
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
index d05e0629bf..32fda03e96 100644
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


