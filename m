Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7C2606A686
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=NdBQGW8V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjj2s-0004zb-5p; Fri, 01 Jan 2027 15:16:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <b0b019d6d31427cd0161016eef2bf5dfe1e0eeb0@kylie.crudebyte.com>)
 id 1xjj2o-0004zI-Oo
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:10 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <b0b019d6d31427cd0161016eef2bf5dfe1e0eeb0@kylie.crudebyte.com>)
 id 1xjj2n-0007lV-8H
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=O2PQWcBZRgO6HREzuImLoJNfIAQF1s4bxKfsnf3Z4ac=; b=NdBQG
 W8VgcY7mqpwnhSLBceMyeTtSyhN6Xy87SJYkNyLYuzvV5P3ZE+CF2SQ8BlIQEzh949lECybOJWrnH
 x7eEt80L+Q4yFsSfKNyZ7AJEMTz+LZwiTwZYjIHvDgIVbtS5OV1POLtXyirL+WmRW0UIPfjO2fVZO
 6sdM0qgB14b4UgUtSvJnVkMnfM4KFQnSX3swuZRh6zu6ypDpHszet5gk8FooKisOAhS2SVwbMjNVO
 EEThx4oVZku+GK3AmMIXFhMUXfx3B+p+d02a4ftlt2UTuX3smEdE6eC+8bkPKBBDIq4f/zL/MJ8cv
 WRT2nYCGyR0pM0564YgHCOHzYWF8Lm+JAhVgYCojtzrOHbeRsOTJuSCHaPxSKwpjAxzQTA0oNaV+a
 1zV7oC4BoLuns33KEmvP0uYUc/WGzZTZwnD0sUx1o20cpBMuI9BrcDyRM5ielpTNe8IpyA85Q7Vc+
 S4MpJs9nu4ZRJi0oLDEHKrOUPWleN9ruKDOivr/dgzTqwg8H18VWMTKquB42pXL/iuHahjMLaQyYt
 APbqTGEjMFeH+KL5wZiRL9+CDixnE76KK0Z2bQW8uSjmPaTZ7QpS6Pnw2fgGwpbUyppN+8GevkHxG
 72nRSfa93QhhxGeoJEHiwdnlzpewRY+b6ho0/YmvcgMh+I8cP2mNQArDwGD4zM=;
Message-ID: <b0b019d6d31427cd0161016eef2bf5dfe1e0eeb0.1798833218.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798833218.git.qemu_oss@crudebyte.com>
References: <cover.1798833218.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Fri, 1 Jan 2027 20:50:48 +0100
Subject: [PATCH v4 04/13] libqos/virtio: add qvirtio_readq() and make all
 qvirtio_readX() public
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Abdul Wahid Khan <wahidzk0091@gmail.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=b0b019d6d31427cd0161016eef2bf5dfe1e0eeb0@kylie.crudebyte.com;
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

Add missing qvirtio_readq() function, as equivalent implementation to
pre-existing functions qvirtio_readw() and qvirtio_readl(), and make
all three qvirtio_readX() functions public.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio.c | 18 ++++++++++++++++--
 tests/qtest/libqos/virtio.h |  4 ++++
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/tests/qtest/libqos/virtio.c b/tests/qtest/libqos/virtio.c
index b9e8f6e89c..5a51efcdf1 100644
--- a/tests/qtest/libqos/virtio.c
+++ b/tests/qtest/libqos/virtio.c
@@ -23,7 +23,7 @@
  * The following qvirtio_readX/writeX() functions handle Legacy and VIRTIO 1.0
  * accesses seamlessly.
  */
-static uint16_t qvirtio_readw(QVirtioDevice *d, QTestState *qts, uint64_t addr)
+uint16_t qvirtio_readw(QVirtioDevice *d, QTestState *qts, uint64_t addr)
 {
     uint16_t val;
 
@@ -37,7 +37,7 @@ static uint16_t qvirtio_readw(QVirtioDevice *d, QTestState *qts, uint64_t addr)
     return val;
 }
 
-static uint32_t qvirtio_readl(QVirtioDevice *d, QTestState *qts, uint64_t addr)
+uint32_t qvirtio_readl(QVirtioDevice *d, QTestState *qts, uint64_t addr)
 {
     uint32_t val;
 
@@ -51,6 +51,20 @@ static uint32_t qvirtio_readl(QVirtioDevice *d, QTestState *qts, uint64_t addr)
     return val;
 }
 
+uint64_t qvirtio_readq(QVirtioDevice *d, QTestState *qts, uint64_t addr)
+{
+    uint64_t val;
+
+    if (d->features & (1ull << VIRTIO_F_VERSION_1)) {
+        qtest_memread(qts, addr, &val, sizeof(val));
+        val = le64_to_cpu(val);
+    } else {
+        val = qtest_readq(qts, addr);
+    }
+
+    return val;
+}
+
 static void qvirtio_writew(QVirtioDevice *d, QTestState *qts,
                            uint64_t addr, uint16_t val)
 {
diff --git a/tests/qtest/libqos/virtio.h b/tests/qtest/libqos/virtio.h
index 89bc2fbed5..564dee448b 100644
--- a/tests/qtest/libqos/virtio.h
+++ b/tests/qtest/libqos/virtio.h
@@ -134,6 +134,10 @@ QVirtQueue *qvirtqueue_setup(QVirtioDevice *d,
 void qvirtqueue_cleanup(const QVirtioBus *bus, QVirtQueue *vq,
                         QGuestAllocator *alloc);
 
+uint16_t qvirtio_readw(QVirtioDevice *d, QTestState *qts, uint64_t addr);
+uint32_t qvirtio_readl(QVirtioDevice *d, QTestState *qts, uint64_t addr);
+uint64_t qvirtio_readq(QVirtioDevice *d, QTestState *qts, uint64_t addr);
+
 void qvring_init(QTestState *qts, const QGuestAllocator *alloc, QVirtQueue *vq,
                  uint64_t addr);
 QVRingIndirectDesc *qvring_indirect_desc_setup(QTestState *qs, QVirtioDevice *d,
-- 
2.47.3


