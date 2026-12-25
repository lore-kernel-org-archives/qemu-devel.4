Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4310606A320
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 08:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLDmyi6k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh0xf-0001kk-CF; Fri, 25 Dec 2026 03:47:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xh0xd-0001kB-Jr
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 03:47:37 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xh0xZ-0008DM-TS
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 03:47:36 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b9515fb1b8so2053350a91.3
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 00:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798188452; x=1798793252; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JPCJmbHZGWS7Sdo35ilq3bvUMLLeFxLDQRi+P6aNzjI=;
 b=SLDmyi6kNMDpBz+kfrJ+V9fWHaOjLWQwb3ZZdWj33iUddVPX2UXcLEvfJTZnkxIK7t
 YUOr556lj+/7No0PKhhM3TVLZh5YtitdOTwczrY5ib3DD2Ps82LrrVGMWA79PIwN+kZB
 /dsLBDX0cNb8XtlsoeRowkC0U89uZ3lRjO+9yWTicJK5g9V98rQAunP6taDdHDUM2BBO
 w2+SLfxLdoCYPjFY40j1vIGMSE4fy912zaSzwOeRNokH+28LdJ/56ZIL/tPblqrRf7Pl
 r8U5vpTqovgGUtR0UQM5sAxz2YOQhR0+WcTAtp/bu+avaPHWi+VfSimHakkURZk5ieBM
 6p1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798188452; x=1798793252;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JPCJmbHZGWS7Sdo35ilq3bvUMLLeFxLDQRi+P6aNzjI=;
 b=evAbUjSbVRVJf+CQQ34qGjP2md4hZfOc42jFwH55mBgJvZYENHBG9NEuJa4ETCtVbl
 0UcTFJ2GPIF7pTwqW5huhWolVl91o51lRjU8tJZxOVtXfBVO+HF0ofh7f+5OdWMx2YS7
 ZofF5cQH222MimpBHw3zHAWoTt9+HAG+CfqTI17bRcyV1j+XMg+sbZaJg9J+lE4qwyVd
 DoMI3Sv6WkfDocVdI5xPY6AYbPp+DeUVIdbXt5bMbI5aVvTKquvjXMSjCmtavVV4br8o
 x7X4q9wdf9Y136C++ZX4ZypbpfPhfRydBATlkmPYW8b2JNtqo2FO9IXAoZutiURjd4pc
 f7Lw==
X-Gm-Message-State: AB4q+uFqHMSYjiahybJquPuwb15tz2EzJ8sY2HvN2qi+pG8ZTw4D8bGc
 qc70WhU0KPYkC/RzeQ9ImHSpZdAZgCmYnxiYEtnD1PEVKEkdZKQfAvD3
X-Gm-Gg: AZFdTZdRPYYWFBZi+Bo2x79mT8sZBk4d5NsiDv0MK3pgVdR8CpLclMJW2rkpUuGVZBp
 gIXLBFA5H9XZyNrjYL5OnjIFeblM6NJk4bxSZkmA/2hrSM0Q/jxDphoCR7mGfnHZlLTqdoH86cn
 ZUoOi9TeDRpd3iFc31uDCD4k6Dm6icLfhpTg/DexybfLsFZaTvWWK5Qqpqbiya59/k/YrBPPPnl
 S+qU1TIJhA6lBQWbr6xZKsPPgTB1bS48ymsqpoFhriMwEaWJq9RurDvYJPH8oGn6NOjEmrO9qOU
 0DaO/LlBnmivoYpP6oPRjJT7VzdNiPfuOLNs6Rf33qHO11yz2ijcGTCyOPYOv58g0Enl+fgN5OB
 JYsgJBjIBjypkkyykfi453w49cW1pEa9d0V91g0fXpotPajzhm4fxjgmGwad91d3td/BqcS5V/U
 QAhRtLic4NpXXIuK7PqzL8E5eulyTlPjyiNQkm5TkZfT9z+mcM0EKxBfx+3xYdjpbg+Xr5pYxFM
 h8tcvCFB3Tp1f3FsFyO9Mt8hGyBSC2SWNsnhkNC7qZdrPHgYL18wa7BZpbvP/KA8L3YPwtfag+b
 DdTXqFLlTYYBfWHMxuZjPncNuBZNLGmp0lyT5plIuSN346Fz+W0bwaDLWpxSbhSzLIPy8szVUQj
 +tqMz08ooUHHPA2tczAPqZZud9YNpIaTb13H8fjRU79kKtgcQ5lTD
X-Received: by 2002:a17:90b:4c10:b0:3b5:9a2:c8ab with SMTP id
 98e67ed59e1d1-3bbbb9d8657mr9167037a91.67.1798188452358; 
 Fri, 25 Dec 2026 00:47:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb830e7970sm25442701a91.15.2026.12.25.00.47.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 00:47:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 25 Dec 2026 08:47:05 +0000
Subject: [PATCH v3 2/3] hw/virtio: verify availability when walking chained
 packed descriptors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261225-b4-virtio-fixes-v3-2-642e49f5e8dc@gmail.com>
References: <20261225-b4-virtio-fixes-v3-0-642e49f5e8dc@gmail.com>
In-Reply-To: <20261225-b4-virtio-fixes-v3-0-642e49f5e8dc@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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

Currently, advancing across the end of a packed descriptor ring wraps
the index without flipping the wrap counter or checking whether the
continuation descriptor is available in the new wrap phase.

As a result, a chained descriptor list crossing the ring boundary can
consume stale descriptors left over from the previous wrap cycle.

To fix this, flip the tracked wrap counter on ring wrap and verify
is_desc_avail() on each continuation descriptor, raising virtio_error()
if it is unavailable.

Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/virtio/virtio.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
index 2f1a6bee19..9abc355b54 100644
--- a/hw/virtio/virtio.c
+++ b/hw/virtio/virtio.c
@@ -1403,6 +1403,7 @@ static int virtqueue_packed_read_next_desc(VirtQueue *vq,
                                            *desc_cache,
                                            unsigned int max,
                                            unsigned int *next,
+                                           bool *wrap_counter,
                                            bool indirect)
 {
     /* If this descriptor says it doesn't chain, we're done. */
@@ -1416,10 +1417,16 @@ static int virtqueue_packed_read_next_desc(VirtQueue *vq,
             return VIRTQUEUE_READ_DESC_DONE;
         } else {
             (*next) -= vq->vring.num;
+            *wrap_counter ^= 1;
         }
     }
 
     vring_packed_desc_read(vq->vdev, desc, desc_cache, *next, false);
+    if (!indirect && !is_desc_avail(desc->flags, *wrap_counter)) {
+        virtio_error(vq->vdev, "Desc next at %u is not available", *next);
+        return VIRTQUEUE_READ_DESC_ERROR;
+    }
+
     return VIRTQUEUE_READ_DESC_MORE;
 }
 
@@ -1451,6 +1458,7 @@ static void virtqueue_packed_get_avail_bytes(VirtQueue *vq,
         unsigned int i = idx;
         int rc;
         unsigned int max = vq->vring.num;
+        bool chain_wrap_counter = wrap_counter;
 
         desc_cache = &caches->desc;
 
@@ -1503,9 +1511,13 @@ static void virtqueue_packed_get_avail_bytes(VirtQueue *vq,
             }
 
             rc = virtqueue_packed_read_next_desc(vq, &desc, desc_cache, max,
-                                                 &i, desc_cache ==
+                                                 &i, &chain_wrap_counter,
+                                                 desc_cache ==
                                                  &indirect_desc_cache);
         } while (rc == VIRTQUEUE_READ_DESC_MORE);
+        if (rc == VIRTQUEUE_READ_DESC_ERROR) {
+            goto err;
+        }
 
         if (desc_cache == &indirect_desc_cache) {
             address_space_cache_destroy(&indirect_desc_cache);
@@ -1899,6 +1911,7 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
     VRingPackedDesc desc;
     uint16_t id;
     int rc;
+    bool wrap_counter;
 
     address_space_cache_init_empty(&indirect_desc_cache);
 
@@ -1918,6 +1931,7 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
     }
 
     i = vq->last_avail_idx;
+    wrap_counter = vq->last_avail_wrap_counter;
 
     caches = vring_get_region_caches(vq);
     if (!caches) {
@@ -1983,9 +1997,13 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
         }
 
         rc = virtqueue_packed_read_next_desc(vq, &desc, desc_cache, max, &i,
+                                             &wrap_counter,
                                              desc_cache ==
                                              &indirect_desc_cache);
     } while (rc == VIRTQUEUE_READ_DESC_MORE);
+    if (rc == VIRTQUEUE_READ_DESC_ERROR) {
+        goto err_undo_map;
+    }
 
     if (desc_cache != &indirect_desc_cache) {
         /* Buffer ID is included in the last descriptor in the list. */
@@ -2069,6 +2087,8 @@ static unsigned int virtqueue_packed_drop_all(VirtQueue *vq)
 
     while (vq->inuse < vq->vring.num) {
         unsigned int idx = vq->last_avail_idx;
+        bool wrap_counter = vq->last_avail_wrap_counter;
+        int rc;
         /*
          * works similar to virtqueue_pop but does not map buffers
          * and does not allocate any memory.
@@ -2080,10 +2100,15 @@ static unsigned int virtqueue_packed_drop_all(VirtQueue *vq)
         }
         elem.index = desc.id;
         elem.ndescs = 1;
-        while (virtqueue_packed_read_next_desc(vq, &desc, desc_cache,
-                                               vq->vring.num, &idx, false)) {
+        while ((rc = virtqueue_packed_read_next_desc(vq, &desc, desc_cache,
+                                                     vq->vring.num, &idx,
+                                                     &wrap_counter, false)) ==
+               VIRTQUEUE_READ_DESC_MORE) {
             ++elem.ndescs;
         }
+        if (rc == VIRTQUEUE_READ_DESC_ERROR) {
+            break;
+        }
         /*
          * immediately push the element, nothing to unmap
          * as both in_num and out_num are set to 0.

-- 
2.53.0


