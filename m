Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA390606A31F
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 08:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=datg59vo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh0xf-0001ko-RK; Fri, 25 Dec 2026 03:47:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xh0xd-0001kV-S7
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 03:47:38 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xh0xb-0008OV-Sm
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 03:47:37 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so3049055b3a.0
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 00:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798188454; x=1798793254; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=592yCWyUinTYQJf1RS68uU3hLNNg2nzkSzmfaEtRJ38=;
 b=datg59voMl6hRPlykL1spe9luMRyXgGBGEZNkd57Yrf1YVzi7gshyBvNa1VyVoXIFt
 EWzwhiiKrjU0rbxkIFJ9dGaJyQhfDr4Qk8cdmHVmkYCN/wDRN8wDeeEM1YPqWo1eivdk
 sLRSK4lcUxQmULa22zMR267eAOlWqxNWcYMgwJ4zu6WpLWTEfiP6Iii1YGK0/gNRODID
 3Y1u2JxDu4lhy5njx/Ecu+YVCmAKNDJkLsvPHNRQYyiygKlh5aU+L+VMkhAm1cK2gAYE
 zgwVp42zTpEXBrRkQLAJo/Wxcp6T56qPz79+/B+BgpVvWWhdIvayzUKjqkVTXew8eMz7
 bh0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798188454; x=1798793254;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=592yCWyUinTYQJf1RS68uU3hLNNg2nzkSzmfaEtRJ38=;
 b=oHIREibCmbzbenXscxmM7rA+PVy/N613F1gJ1Bac1V7kkVvGSZJ4kqVT9RM4+x63b2
 lF7eMUijG3QObHKpf1H62oLkUffScZwZkztS768DF4sWDUlJX+NSK34HewvTZMXPlWG8
 Xxe9Txfquk4WTC2j4NnJ/qiaMs/ogQsToUVP4+gs6kCCBXx201RndC5zjBaGYKxHHjhf
 gIZ6Ie8ilyCTvTEwrpsupq0w+cPjX2prR+ehYyFQ3XeofHZgzKHHg2AQSDAJFhdjUHTa
 XGg34hUabaYmdhoPnLDfT5xG5Ea9b5uH42HHInBvGOqV5IlE0oBU6YM0kiJlPBni7lrN
 d7pg==
X-Gm-Message-State: AB4q+uHHWxFGgeOqZo2mYoTq7G6qiPjRtxQTrdRvCYYqUOsnAslwwV/G
 ApSdr7rM3EqkxSRU4UmmahoLK0sO7wgrhEC2isB0+gpqWfwlF1QG2WscOUHB7UWR
X-Gm-Gg: AZFdTZeG+N3e1ONH02NApoeY6lmDsMO59AKTLHKJ/LEibx6DG5CGP2NsKRkD/6Tqyqg
 h/iGr13ypIAPiJ57cQJ118922MnZirPZUC45YaQ4ctNX4Fv1CIgQPVoQqw/vaJApnKlDCR0Zb0U
 Y+EXBW6nb3oEKLpzQZPqXPsynn6uHLTGrA7XGXAJHG8ytK48mp781slrLqbBrfe8MOJ+14/mKCU
 66kMVMf4Tp0EfZTGyOHxgj1JOU1n2KpgBC27vNMlMk6BngEqUOq/YN0aS5sRApAWlwXc+kHnAHl
 stNF70LbcdZKYUyOoQD8k6bAmzPM3cirBmof+wweufgrxxjwDkxq/y4I28CceJT0kF+8EGNIbtK
 F5APYJh6P78DkwG6v2LN/vs1AHbI3Tz1khoF9XG+ftsuYzA28C/kLZMKuCYcQyrWPsMv0a2lpVa
 Usrkl32yVA+NWVIS9GhaGo20AMh4DhiDijg2F5DyopMwydURZA7wyjz4INAu2WJqiPyNhBVmG9d
 jDLRnHMizRFCAKsDqtKMP1inKFKgyfzHqi9WqPhvUpe9PCPn1ttWs+wn3wPnomiuCGymU2mgJON
 1OMUwbCz9M3BQ/vSgzHhSzQkj1xXAvUEXLnVwgmWYqOgxyRKFYoifmsxhIeyMJCKeButED+KTDY
 p8/bUTkArMT3wkxys8m+l624SNHuda1VVl9thsvdz56ScW3rXm3Qf
X-Received: by 2002:a17:90b:560e:b0:3bc:368:cdd3 with SMTP id
 98e67ed59e1d1-3bc0368cfc3mr4550953a91.45.1798188454130; 
 Fri, 25 Dec 2026 00:47:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb830e7970sm25442701a91.15.2026.12.25.00.47.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 00:47:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 25 Dec 2026 08:47:06 +0000
Subject: [PATCH v3 3/3] tests/qtest/virtio-blk: add packed ring wrap chain test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261225-b4-virtio-fixes-v3-3-642e49f5e8dc@gmail.com>
References: <20261225-b4-virtio-fixes-v3-0-642e49f5e8dc@gmail.com>
In-Reply-To: <20261225-b4-virtio-fixes-v3-0-642e49f5e8dc@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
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

Add a qtest reproducing chained descriptor wrap-around in packed
virtqueues, verifying that QEMU raises VIRTIO_CONFIG_S_NEEDS_RESET
when a continuation descriptor across the ring boundary is not
available in the new wrap phase.

Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
AI-used-for: tests
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 tests/qtest/virtio-blk-test.c | 117 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 117 insertions(+)

diff --git a/tests/qtest/virtio-blk-test.c b/tests/qtest/virtio-blk-test.c
index a7e864ee81..e72b32aa2d 100644
--- a/tests/qtest/virtio-blk-test.c
+++ b/tests/qtest/virtio-blk-test.c
@@ -879,6 +879,119 @@ static void *virtio_blk_test_setup(GString *cmd_line, void *arg)
     return arg;
 }
 
+static void packed_write_desc(uint64_t ring_addr, uint16_t idx,
+                              uint64_t addr, uint32_t len,
+                              uint16_t id, uint16_t flags)
+{
+    struct vring_packed_desc desc = {
+        .addr = cpu_to_le64(addr),
+        .len = cpu_to_le32(len),
+        .id = cpu_to_le16(id),
+        .flags = cpu_to_le16(flags),
+    };
+
+    memwrite(ring_addr + idx * sizeof(desc), &desc, sizeof(desc));
+}
+
+static void packed_wrap_chain(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QVirtioBlk *blk_if = obj;
+    QVirtioDevice *dev = blk_if->vdev;
+    QVirtQueue *vq;
+    uint64_t features;
+    uint64_t req0_addr, req1_addr, req2_addr, req3_addr;
+    QVirtioBlkReq req;
+    char buf[512] = { 0 };
+    uint8_t dev_status;
+    gint64 deadline;
+
+    features = qvirtio_get_features(dev);
+    g_assert_true(features & (1ULL << VIRTIO_F_RING_PACKED));
+    features &= ~(QVIRTIO_F_BAD_FEATURE |
+                  (1ULL << VIRTIO_RING_F_INDIRECT_DESC) |
+                  (1ULL << VIRTIO_RING_F_EVENT_IDX));
+    qvirtio_set_features(dev, features);
+
+    vq = qvirtqueue_setup(dev, alloc, 0);
+    g_assert_cmpuint(vq->size, ==, 8);
+    qvirtio_set_driver_ok(dev);
+
+    /* Request 1 (indices 0..1): valid 2-descriptor flush in wrap phase 1 */
+    memset(&req, 0, sizeof(req));
+    req.type = VIRTIO_BLK_T_FLUSH;
+    req0_addr = virtio_blk_request(alloc, dev, &req, 0);
+    packed_write_desc(vq->desc, 0, req0_addr, 16, 0,
+                      (1 << VRING_PACKED_DESC_F_AVAIL) | VRING_DESC_F_NEXT);
+    packed_write_desc(vq->desc, 1, req0_addr + 16, 1, 1,
+                      (1 << VRING_PACKED_DESC_F_AVAIL) | VRING_DESC_F_WRITE);
+    qvirtqueue_kick(global_qtest, dev, vq, 0);
+    while (readb(req0_addr + 16) == 0xFF) {
+        g_usleep(1000);
+    }
+
+    /* Request 2 (indices 2..3): valid 2-descriptor flush in wrap phase 1 */
+    memset(&req, 0, sizeof(req));
+    req.type = VIRTIO_BLK_T_FLUSH;
+    req1_addr = virtio_blk_request(alloc, dev, &req, 0);
+    packed_write_desc(vq->desc, 2, req1_addr, 16, 2,
+                      (1 << VRING_PACKED_DESC_F_AVAIL) | VRING_DESC_F_NEXT);
+    packed_write_desc(vq->desc, 3, req1_addr + 16, 1, 3,
+                      (1 << VRING_PACKED_DESC_F_AVAIL) | VRING_DESC_F_WRITE);
+    qvirtqueue_kick(global_qtest, dev, vq, 2);
+    while (readb(req1_addr + 16) == 0xFF) {
+        g_usleep(1000);
+    }
+
+    /* Request 3 (indices 4..6): valid 3-descriptor read in wrap phase 1 */
+    memset(&req, 0, sizeof(req));
+    req.type = VIRTIO_BLK_T_IN;
+    req.sector = 0;
+    req.data = buf;
+    req2_addr = virtio_blk_request(alloc, dev, &req, sizeof(buf));
+    packed_write_desc(vq->desc, 4, req2_addr, 16, 4,
+                      (1 << VRING_PACKED_DESC_F_AVAIL) | VRING_DESC_F_NEXT);
+    packed_write_desc(vq->desc, 5, req2_addr + 16, sizeof(buf), 5,
+                      (1 << VRING_PACKED_DESC_F_AVAIL) | VRING_DESC_F_NEXT |
+                      VRING_DESC_F_WRITE);
+    packed_write_desc(vq->desc, 6, req2_addr + 16 + sizeof(buf), 1, 6,
+                      (1 << VRING_PACKED_DESC_F_AVAIL) | VRING_DESC_F_WRITE);
+    qvirtqueue_kick(global_qtest, dev, vq, 4);
+    while (readb(req2_addr + 16 + sizeof(buf)) == 0xFF) {
+        g_usleep(1000);
+    }
+
+    /*
+     * Request 4 starts at idx 7 (16-byte header) and chains across ring wrap
+     * to idx 0, which holds a stale wrap-1 writable 1-byte descriptor.
+     * Without wrap validation, QEMU completes a valid 2-desc flush request;
+     * with wrap validation, QEMU rejects stale entry 0 with NEEDS_RESET.
+     */
+    memset(&req, 0, sizeof(req));
+    req.type = VIRTIO_BLK_T_FLUSH;
+    req3_addr = virtio_blk_request(alloc, dev, &req, 0);
+    packed_write_desc(vq->desc, 0, req3_addr + 16, 1, 0,
+                      (1 << VRING_PACKED_DESC_F_AVAIL) | VRING_DESC_F_WRITE);
+    packed_write_desc(vq->desc, 7, req3_addr, 16, 7,
+                      (1 << VRING_PACKED_DESC_F_AVAIL) | VRING_DESC_F_NEXT);
+    qvirtqueue_kick(global_qtest, dev, vq, 7);
+
+    deadline = g_get_monotonic_time() + 500000;
+    do {
+        dev_status = dev->bus->get_status(dev);
+        if (dev_status & VIRTIO_CONFIG_S_NEEDS_RESET) {
+            break;
+        }
+        g_usleep(1000);
+    } while (g_get_monotonic_time() < deadline);
+    g_assert_true(dev_status & VIRTIO_CONFIG_S_NEEDS_RESET);
+
+    guest_free(alloc, req3_addr);
+    guest_free(alloc, req2_addr);
+    guest_free(alloc, req1_addr);
+    guest_free(alloc, req0_addr);
+    qvirtqueue_cleanup(dev->bus, vq, alloc);
+}
+
 static void register_virtio_blk_test(void)
 {
     QOSGraphTestOptions opts = {
@@ -909,6 +1022,10 @@ static void register_virtio_blk_test(void)
     opts.edge.extra_device_opts = "serial=012345678901234567890123456789";
     qos_add_test("get_id/serial_short_trunc", "virtio-blk",
                  get_id_serial_short_trunc, &opts);
+
+    opts.edge.extra_device_opts = "packed=on,queue-size=8";
+    qos_add_test("packed_wrap_chain", "virtio-blk",
+                 packed_wrap_chain, &opts);
 }
 
 libqos_init(register_virtio_blk_test);

-- 
2.53.0


