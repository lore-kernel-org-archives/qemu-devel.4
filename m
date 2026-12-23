Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B75606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAqiHRFN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgGtv-00044g-71; Wed, 23 Dec 2026 02:36:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgGtq-00043D-RJ
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 02:36:38 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgGto-0003Dv-EP
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 02:36:38 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f596345d15so8897605ad.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 23:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798011395; x=1798616195; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9djVh1uDwcvTdjDu+VJe509zggQy4XFs6vjZf1tGepE=;
 b=PAqiHRFN6ZwMBlNVPkC2sw+QxMhMngXCY1U257fnMmk/8NAJfbeQjvTK55p9g3QWVR
 QUQnH6HT42v85ANOSpSpfF9apVwDh5cdT2zd2MLHOEWNoRFsE7fp+Ao/OzCaM1UB+qek
 Wk5fiZVXU/k1PfhugmtCu82vegv6VKY8y8lUKgeSIrM2vbiDWSeo415sGdGydgsDh8rB
 dD6HGjPpJnDcfA6mN9tSbkEHghQoUbqy6iVGWNeJVtgNw9yBd9Y/oG0jwsOj+BvQ5ek5
 shIvOr0OajdBEsQ1J2nDDyBqfqbgzTVbiTPG5AtARmgYSV7cnGu6kS36D7wvanCh6j6R
 fpsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798011395; x=1798616195;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9djVh1uDwcvTdjDu+VJe509zggQy4XFs6vjZf1tGepE=;
 b=WgCFIzN9sz9uXkUf9NKfOA2hceHmN3pslLDA7cotsCG1snxtlIrBBiXKx5zDadgZIE
 kcBX93z8qUxJEGIzjDwABpPwhvz6KXAv4H1Va1B6f5KL3xIjYl74k7BWP7uxUeV+anxk
 G5Cp9RiktfuP0NDbsa7cUzvimv7DnBbcdT6mz4fg+JBAa+85J5AjifWtQLjjK9w9j/hn
 ohSbsChcZdDzxv/lOfOiHTI4Avls4bqVW+BMw6XI4zh3MuZSOCgfPf3NnE8D7i6Xf+5f
 CF3+qlhBDBjyawZWk15Yv3zAE4zBb0CpXaZLfsHF17qVExZdenS+AfVEuFjl/KttC+KU
 xuKg==
X-Gm-Message-State: AB4q+uGev39hHrIyKVmap92ufSsAhoh/1fiD0XLLoznCB0hDPNujyg/j
 1fwrGyFVTG5FPmsKasp/xSztfiRczOiBxS5fIkdoQf8fq50ppdKjsVmc
X-Gm-Gg: AZFdTZcH4+jh1isa+92q/dipIk54P+cetggXDRggyY6OFc4/UxTK0zVGAz50+nYS2i2
 E0NlO5g5TFng6YJU2g72lTgi5sFC1QIvcx5+LQUR13AqfHjZ/PN7kmmtsLpEyrWti6lbs70W/6b
 Duxyf9opcmtJHeeQ39s6a47081iHer565NegvkowlEIsi+IuPLltP2CU7oLdj1yIGIkIaCk5Xz6
 EhWnwvpoVLlWTiFDTM/yv1UZgLHQqqj6N740H8AIbJtsd4nDdc4J0edARazaRzy/dI2IBGhn48u
 ahMvOpBh9FbbCJtzk8ETu7+Nnbbjgk3EpDyTMwwamqEHjmqhOA11MHZ9/GVKfXXwakU5nlOyH1H
 XGG91v6F6+zDE1A5oj7nOLxBxJ/1kCoGRfITS6iF2+dgAiL6lbevp0kqczeZdPSnAwoUX3+mCVG
 fHg9feXfYm5L8bGfcfzWJ2rkZ7yL92UlUblRynh3L438R+Juj+A31kh7MN0w0CahNSkXuB7hbv1
 Pwoex7yBshm88JvyfJNEBHtN5yBiu33mYb6gppSTqnyAU3WCcGNtZbtdceJ3JpyIWc5qil7n3AC
 ZxoMRC3AphR0NqFDyVHr5C4YEn49r+rwk3vP2DYIHIHRqW0vIUCcsFRDz454rLRH/AUQ1hhUnX/
 WTVZvRrhJj+kL5WwW/Ske+rIp7sjzkwT7NES9p+dqN+GLXslVYuKo
X-Received: by 2002:a17:902:f651:b0:2f7:6f39:8eaf with SMTP id
 d9443c01a7336-2f7722fde78mr39360465ad.34.1798011395047; 
 Tue, 22 Dec 2026 23:36:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7882f4b09sm15894525ad.33.2026.12.22.23.36.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:36:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 23 Dec 2026 07:36:25 +0000
Subject: [PATCH 3/3] hw/virtio: check descriptor availability in packed
 chain traversal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-b4-virtio-fixes-v1-3-f488396448fa@gmail.com>
References: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
In-Reply-To: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x629.google.com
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

When traversing a chained direct descriptor list in a packed virtqueue,
virtqueue_packed_read_next_desc() advances the ring index and wraps
around vq->vring.num without updating the wrap counter or verifying
that the continuation descriptor is actually available for the current
wrap phase.

Track the wrap counter across ring wrap in
virtqueue_packed_read_next_desc() and verify is_desc_avail() on each
continuation descriptor, reporting virtio_error() if an unavailable
slot is encountered. Also handle VIRTQUEUE_READ_DESC_ERROR properly in
virtqueue_packed_get_avail_bytes(), virtqueue_packed_pop(), and
virtqueue_packed_drop_all().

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


