Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0189E606A338
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCdeoDlK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgGts-00043q-OE; Wed, 23 Dec 2026 02:36:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgGtq-000433-Fl
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 02:36:38 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgGto-00039q-25
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 02:36:38 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f717c96531so10571035ad.3
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 23:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798011395; x=1798616195; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y4qepC7abi3jhBVRbzVIe8AAGNnrsKpeClpRG6Pq+Rs=;
 b=QCdeoDlKU6CmOZnUPfV/zaM8YmVW6MR7QsQKAtHfZWU2TAGKZIeqMvD0o4yQzm29zQ
 vqtexuuHkRuELkw6tYQKSbqW7xpQ3HspYeHaaNgGk+4OxDGnLo/FaqqN0J2V20y8ihBi
 dTN4KeN/yyNZ80LpN6s3m/pCHvMksOEZvfZ4d+Wqu9zE0fNXhyWMBPFPysILoe45dt7C
 X9XZw01QjPVSoKCwsj/hdbAvel9j7mLHb+9QcyyrcKa8Tf89Vqq4E0TRW1aefLwYxtV+
 GE79gXgBkk/vQjuzvyOrnSplkG9+lui2sELZqVEq9mCNal4Rym4Prl8SStM7SognoGsS
 m5mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798011395; x=1798616195;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y4qepC7abi3jhBVRbzVIe8AAGNnrsKpeClpRG6Pq+Rs=;
 b=WLVaPOyy/ESD98wvt+lSKj9qHOWeOx/Pl+Wx5Z02sLlqMvbkbiQw89FUL3GDQzkUNg
 yzYazuQubOzQ6+M6dOd2HHu31m5qWeDctbKqVQXu5lgfRtD0j1R+4qwHOWvZz1qpF4lR
 W1i2pw6Y918yp9RdWZRMEjOoK3Z1ZAB84vhRZWR+wzMpgXdaZU+LB99ziF2QeXMpRF6H
 6HPNi/51shCyIKHkUN6qf91H1Cx9Bn/Hoc2aS6k8PnqJvvt72HPl6x1iskieD7i18O+v
 WjkeWDwccsmwGivO+6h4CFpMmgQZxrre6mXZqmpz3G7kQs3y9fgSzccx1wxBhYFNuDQJ
 4S8w==
X-Gm-Message-State: AB4q+uFlooXgqE0jws4PBa0C7ggaxrB97tx91geCjHcLxVoo9UHpbpAO
 fJv61orYaElnrSCBkRQfTL467mNmAS9IByw8e+cdvu24gJHBqvJl87dUNK+WmWBZ
X-Gm-Gg: AZFdTZcsggocf+JheqCAn4OrhkdSiJEFcySN03+ANJRY4ZFgjrSGGFJes1d59qhTqjI
 aRTUgaZeYygyROnUvEk7epo/HVOVSstDCxGTxk8XBAj/NsWqBPjF0BbQ0asQdnXSP4xs8XCDzz9
 JcNjrhq2ZOmXuzXduPirkPmYXhmWpIxSFarMvwE6qsYMJPLfgqOqblA8nv6Cu06oUPVgquAxfNv
 bwpx9tjAnfK+oNzgkISItxUTVc0j877HciA2YrxxieF7wteYXniDL2p7/rOOh0AoUKbjzw5gh/X
 a3sNpYi1HlbCrrEZkYz9B9wUcGfrpk7WxJJjOpH3rpQdJzGk7gkurrdDyatn3BXTHYx/cKX4uUK
 Yy00yyj6COjFT04av+Xq0ONIdyNoIpNBjmBrrtEvvesMof+ZPwn+mzH3TITGSyi8oH0ZVAmaRYu
 1YZ4ITyfnyOmq8usw4C2p3Z7sz39W+oTSfdVmn/3OJIZi8eX3pVEKnkZDoaurPC0PN6A3ilYelB
 mA8eSQ+kzTYmwJQImuvzZf2kZcxqqp+FzaGjAugdSFvY3vewfxtXb3Mn0i3+WeP4p4mnU7cQ4cN
 wTTyF78JJcvtwYVOK79HZVp0GnxuetKgQtVgkLTeXTNgRSfmxLDfU97ZWb+gK5sieLxqx94pWDC
 CBIFB0+/e88z0GRxjZ7ZbqODLr3NL4Fu5lJNjOqCTKRtxLLnT+UpbH/Snr0zlvZNrS3GVNHjLPg
 ==
X-Received: by 2002:a17:903:191:b0:2e9:6788:9381 with SMTP id
 d9443c01a7336-2f771d456c8mr36139095ad.7.1798011394277; 
 Tue, 22 Dec 2026 23:36:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7882f4b09sm15894525ad.33.2026.12.22.23.36.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:36:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 23 Dec 2026 07:36:24 +0000
Subject: [PATCH 2/3] hw/virtio: validate indirect descriptor flags in packed VQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-b4-virtio-fixes-v1-2-f488396448fa@gmail.com>
References: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
In-Reply-To: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per OASIS VirtIO v1.2 section 2.8.7, a driver MUST NOT set both
VIRTQ_DESC_F_INDIRECT and VIRTQ_DESC_F_NEXT in flags, and indirect
descriptor table entries MUST NOT set VIRTQ_DESC_F_INDIRECT.

Reject outer descriptors combining VRING_DESC_F_INDIRECT with
VRING_DESC_F_NEXT, as well as nested VRING_DESC_F_INDIRECT entries inside
an indirect table, in both virtqueue_packed_get_avail_bytes() and
virtqueue_packed_pop().

Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/virtio/virtio.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
index 2f1a6bee19..5c91dc1594 100644
--- a/hw/virtio/virtio.c
+++ b/hw/virtio/virtio.c
@@ -1460,6 +1460,11 @@ static void virtqueue_packed_get_avail_bytes(VirtQueue *vq,
         }
 
         if (desc.flags & VRING_DESC_F_INDIRECT) {
+            if (desc.flags & VRING_DESC_F_NEXT) {
+                virtio_error(vdev, "Indirect descriptor with NEXT flag");
+                goto err;
+            }
+
             if (!desc.len || (desc.len % sizeof(VRingPackedDesc))) {
                 virtio_error(vdev, "Invalid size for indirect buffer table");
                 goto err;
@@ -1487,6 +1492,12 @@ static void virtqueue_packed_get_avail_bytes(VirtQueue *vq,
         }
 
         do {
+            if (desc_cache == &indirect_desc_cache &&
+                (desc.flags & VRING_DESC_F_INDIRECT)) {
+                virtio_error(vdev, "Nested indirect descriptor");
+                goto err;
+            }
+
             /* If we've got too many, that implies a descriptor loop. */
             if (++num_bufs > max) {
                 virtio_error(vdev, "Looped descriptor");
@@ -1934,6 +1945,11 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
     vring_packed_desc_read(vdev, &desc, desc_cache, i, true);
     id = desc.id;
     if (desc.flags & VRING_DESC_F_INDIRECT) {
+        if (desc.flags & VRING_DESC_F_NEXT) {
+            virtio_error(vdev, "Indirect descriptor with NEXT flag");
+            goto done;
+        }
+
         if (!desc.len || (desc.len % sizeof(VRingPackedDesc))) {
             virtio_error(vdev, "Invalid size for indirect buffer table");
             goto done;
@@ -1958,6 +1974,12 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
     do {
         bool map_ok;
 
+        if (desc_cache == &indirect_desc_cache &&
+            (desc.flags & VRING_DESC_F_INDIRECT)) {
+            virtio_error(vdev, "Nested indirect descriptor");
+            goto err_undo_map;
+        }
+
         if (desc.flags & VRING_DESC_F_WRITE) {
             map_ok = virtqueue_map_desc(vdev, &in_num, addr + out_num,
                                         iov + out_num,

-- 
2.53.0


