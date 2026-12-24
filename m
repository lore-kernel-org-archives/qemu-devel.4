Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABAD606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3tbiI0L
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfJZ-00067L-5G; Thu, 24 Dec 2026 04:40:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgfJW-00066F-OL
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:40:46 -0500
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgfJU-0005sc-KW
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:40:46 -0500
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-ce15b24ec2fso1068981a12.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798105243; x=1798710043; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Kt57wjAXH8vZB0PetdCJ3Q0RtTmBS7yGISIDFU74nzw=;
 b=n3tbiI0LJn52mLcYi2QlRiZKzBVgCm6ix8u55tyIyFuyr7K/UU5+dsvmetcsmT5b6q
 YWVT8FzcmXBGj3Q1x7xstw5FCYRUsQ64WNS77e8mNqJgQdeU834F1cxccPFYm4+6L7+t
 M3lXRe29HaE4BZ0nbqdRhbyH5kytsdoHqDj5p/PA/g+8LYxEf6UWZ356V1/VjTpTGodj
 8wxFKC1aDs9dr/ND1IUnrsQZwyhDux3OVyThxKW6ajrK+QYpeJrAjogFoVuniHYbmrPW
 PSXQ9p/SlU1mwdFNEBNxhlh3Pg733X5Ch9fNilh/3qJv0ps/4ZG6K4SrT/KCDsxMsOzL
 J+nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105243; x=1798710043;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Kt57wjAXH8vZB0PetdCJ3Q0RtTmBS7yGISIDFU74nzw=;
 b=McOGZAA7uTjvlvhS45C3NMsk6jJ6G12kCS1pC2YFpK/JssL65+sNb1Fi2vBgNFGjsM
 C8ktzHa1/Q1HyzGG5ODJBEon1slkoQ9yvVPA724dGLCpvUPx95N7rER6u4sRIrGZUuCU
 L5o8iGcjTuESRPNMcwEfTCbt73eQVceHTNyqg2IIdN4imQokswHRY2A6BQzG4Z4230V8
 ed047vvCGdxXXcI+TP0c4a9zgU05d48IuTp8tcYNlAd/Ju1ZqpBrDouGxhlruyM9jUsk
 gDx2GFiQBk634L+D9mZpxjFQvgnI2XPwltz7Xg/3Sn2u5NCDHiD7wpUxpnV/IlF+OW0S
 tSoA==
X-Gm-Message-State: AB4q+uFs6FtRDQ4N3Z4/X5MBpXadIiRpg5rzqJu5T5Y5SxSHPJPCK4Gu
 SyXunC3zGJntyfbyjbDcpS7Owawd8JD1VhdvADrtYQ9wrlBGB42kx9tv
X-Gm-Gg: AZFdTZcB0Sb9yfLUNH9lzv8syZr12yBY0Xb+Nc55v8evp4XP1yfQoHCgm68zS58n/VH
 9+DQ9hL9lUk7hzjPMQdMpxMQ4Bpt9+ZuorOMjJ+0SfmpjUC7xuFYeB4PW2V4Ii83FmOlNe/69qV
 C4rrF1/kGG9Jz4YBl+wv+Ee5FTj4SQlCEP24cujDLbLBVA2H+sYyJafSy9hZUtWwaBXLqkC+r0k
 5V56xhzZnPBxdEF6016T84mtazIjWDko5MaZNfFzfMsVVbJ3zEDyybpmlVOTbtmpDSLZTiasq07
 /2nGxgRbwzyhTFU6mNEVToF1Kg7HtcGQ5/gwoWAEMQ9vA0tNUMk6AfU6I8Ga0fplZAaSKtKi7Ez
 xVwMya/Suah1MrVImqW6+fKxdeZ00B83OHPa0wmZWoX2M4W0+wlCCG4NHyPkBLEaM4LM+E3RmWe
 PXaAnID2Ni3yjBT2k7Snk0avPbkNxNkPDjLo9bQxsYSb3nlz/n56H6kfQtof85Lb0wt/9W/NpT6
 bTEC79rZCrbszs9nalspEXPtwjJ+Rvofyo2K0ALTkidMH9et9r/eXgUPO8+RRr8fxwQl8XDtou4
 mrpIoxcEP0DEAMU5fh3lZggIJU1L8W3jC/c/wPUCY8bOeEZUsU9xDgrmtUBqgrJgxgoHia8Hnt6
 1cP3GA1ikVr6UKHty6uO4c9yHtHsI6wH6l8whOoXcxCIbwppm33t+7s3uxfuAIGaK/oDX5i6+ig
 ==
X-Received: by 2002:a17:90b:52d0:b0:3b9:bdb4:8164 with SMTP id
 98e67ed59e1d1-3bbbbbce456mr6813072a91.64.1798105242730; 
 Thu, 24 Dec 2026 01:40:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b229c3sm27600133a91.7.2026.12.24.01.40.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:40:42 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 24 Dec 2026 09:40:27 +0000
Subject: [PATCH v2 3/3] hw/virtio: verify availability when walking chained
 packed descriptors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-b4-virtio-fixes-v2-3-3ba57d4dc0d0@gmail.com>
References: <20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com>
In-Reply-To: <20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52a.google.com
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

Currently, advancing to the next descriptor in a packed chain wraps the ring
index without flipping the wrap bit or checking if the target slot is available.
Because of this, a chain that crosses the end of the ring can consume
stale descriptors from a previous cycle.

To fix this, toggle the wrap state on ring wrap and check slot availability
before reading the next entry, aborting with an error if it is not ready.

Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/virtio/virtio.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
index 5c91dc1594..914ac1e25f 100644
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
 
@@ -1514,9 +1522,13 @@ static void virtqueue_packed_get_avail_bytes(VirtQueue *vq,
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
@@ -1910,6 +1922,7 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
     VRingPackedDesc desc;
     uint16_t id;
     int rc;
+    bool wrap_counter;
 
     address_space_cache_init_empty(&indirect_desc_cache);
 
@@ -1929,6 +1942,7 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
     }
 
     i = vq->last_avail_idx;
+    wrap_counter = vq->last_avail_wrap_counter;
 
     caches = vring_get_region_caches(vq);
     if (!caches) {
@@ -2005,9 +2019,13 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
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
@@ -2091,6 +2109,8 @@ static unsigned int virtqueue_packed_drop_all(VirtQueue *vq)
 
     while (vq->inuse < vq->vring.num) {
         unsigned int idx = vq->last_avail_idx;
+        bool wrap_counter = vq->last_avail_wrap_counter;
+        int rc;
         /*
          * works similar to virtqueue_pop but does not map buffers
          * and does not allocate any memory.
@@ -2102,10 +2122,15 @@ static unsigned int virtqueue_packed_drop_all(VirtQueue *vq)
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


