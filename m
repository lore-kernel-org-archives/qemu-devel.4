Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2404606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3HSSB8F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfJY-000670-L9; Thu, 24 Dec 2026 04:40:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgfJW-000667-CU
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:40:46 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgfJT-0005oy-PB
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:40:46 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso1301639a91.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798105242; x=1798710042; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OgQAMwNnMmMAI8lcNUhtuffa3Rc4G5wbH/FrsKXvpvo=;
 b=N3HSSB8FCOo3BSLgli1eodmhUEvzyVS8NTXP+8MlR0wwOj+cq/NL/9mAL+yd4FchNK
 wn9al5S8S/lhWP3OIlVp6NnVM/2QxCQYFJ4m5Z3lUxPopqg6wMvCRqkMTTro2PL9lu/i
 5eztwSyuwFFNDBLWq1ZVYXoXBsx9OlndMFQf/ani5n0BF6DN8dKGB/vcJaA58OuBr6vz
 rBYswCxWF7my6Uf9tBvHgOWB/pQ2c/hR9IrtCHNSQUgRk7qqRV4eTRgt914oFaS3IWXF
 oOmOf+r92uvUZtsS1hEVqvErfhnCBHcQogPyUIjTnZbTb/RpIvHAN/L9B4wl68KkiK7F
 0YVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105242; x=1798710042;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OgQAMwNnMmMAI8lcNUhtuffa3Rc4G5wbH/FrsKXvpvo=;
 b=X72pruWRry3KSBrHuBM0JbWtJS08YI0IpX5sc1zCVs6+OjCnRyBkKBW6TQN1Dh0bt4
 o9xl/yC9QgKzycU5T8pvL7hmR/SvrW9BbsvJ98F7HIbwQU9Rw++ffKK9f1kZcK6QKMOu
 UT8n9hp6U4uXZemnZW9FZVjIiliX6l/qs91/CazOp6fnfhAq9AX8nIYIIxr/Aa8F3424
 eCyrgOLa88cAGHAf3orEOa6xKuB02olaVUYLjuzYq3s1IqUEjK9MuskKRWwUEjDonrYH
 m1f9H4vBICRaU+HgxEMDdMaT6WRnMfxxUTiT2nIOcIiKSgXN/L9s5oyw58LceMuYP4G0
 HXVQ==
X-Gm-Message-State: AB4q+uGaEO9DeT/CMObzemiw8jZcqxJqx0g2EIrmZH1opkQELaAnMEJd
 qmFSy811iPzApDJEFpUIzR819WMjIvyBjjkUz7ZUu+eAWEY7HbDhVofg
X-Gm-Gg: AZFdTZdrZjajC2gyJSEnqMLmZYR1JFIWQDhu3NMZ+/BBeA3hbpnNbGLLaLHO7X15iu9
 8O4TLXHBIRTKIVbKF9XBxnhKo+oLmc1yBOk70sAmPDpaaz/NpiSnnjQMR3X6jsLsamnPTjubMXC
 iuRAfHG7Xi9GUaSeqlZlEa1p6UossWFXkm0X+WLb4If/n0aEXYL58OPvCOo4KZ0zWqEgh6nhjs5
 sWgrMAYnJW6hNyGFjSjDwH/2A3q/HTwYV0wKFux1/2w72tPmmUobQI1DXiktbwIYiLYFxW6Zoa2
 1D2phu5p5oRsR432f+tSxTaBDV+rPWn6UnggmkJ4XVFyiE4y3OD9T0PjkRsGlM9G6dQBfMHi9PE
 yoKnbnRt9TMt9EsifdKeazdrQ1tuQyqzy180587mAHGfcrNb6p0HnZlgOABb9/e+lKO6Xfd7Q3r
 nb/wz6mzZwSJd6Y+xbieGzmDPGV4WCkqAg0EXaKNweppadj/vPVkkd6NI1DOdv0+0fIqTf5BHYY
 8qKG/ThI82VSWFxIR3M9fNkiDmx5Wy1zsZ42b0EW2xM/qg8J0hQSNLWpUm8ClN9E7+glwe4HjeV
 7/AK/N3i+Bjezp7IvQ5CCWWKWASJf47SxVykzkuF5awsNyMHb64FK3FSPM1zJay0e16TE3igyRk
 RgZuI+yz5DgVsUDcro26a2ORYMCgZbLe8i2u+zRZdFLPXZUK/eEV7
X-Received: by 2002:a17:90b:2fcb:b0:3bb:a3ae:9d18 with SMTP id
 98e67ed59e1d1-3bbbb7c6519mr7285578a91.51.1798105241953; 
 Thu, 24 Dec 2026 01:40:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b229c3sm27600133a91.7.2026.12.24.01.40.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:40:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 24 Dec 2026 09:40:26 +0000
Subject: [PATCH v2 2/3] hw/virtio: reject invalid indirect descriptor flags
 in packed rings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-b4-virtio-fixes-v2-2-3ba57d4dc0d0@gmail.com>
References: <20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com>
In-Reply-To: <20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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

Currently, QEMU accepts outer descriptors that combine indirect and chaining flags,
as well as nested indirect entries inside an indirect table. Consequently, a
buggy or malicious guest can chain multiple indirect tables or
trigger unexpected descriptor walks instead of failing cleanly.

To fix this, abort with an error when indirect and next flags appear
together or when an indirect flag is found inside an indirect table.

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


