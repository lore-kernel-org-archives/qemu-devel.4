Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2E8606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJF9b62x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiRQY-0007Hg-1h; Tue, 29 Dec 2026 02:15:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <samanyu.goel16@gmail.com>)
 id 1xiRQW-0007Gb-1o
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 02:15:20 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <samanyu.goel16@gmail.com>)
 id 1xiRQU-0000H2-5O
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 02:15:19 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8f24950ad78so2441681b3a.0
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 23:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798528516; x=1799133316; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=k/kQm1jbeweBnfxYR3ftaNi4yHyd0Vmiye2eMboi/Ac=;
 b=aJF9b62xu/3OV/TLvn58lU3Mg+LU2vFd+8eOsj6gcrDRylJ8rKlGDsuEOAuRZNQ1F8
 smO4QjmX/pxJexT6V4/cQ+tNqwoMABw8Nj1HPkuAtxIwLlHgbg3/TkEDMIOPPG7Z1Or6
 814V/eCOOY3uKUdi4ueUISzTnt5r7CMXu+LvaERx30TCN/NuLN6YqhiNr2WpGJdBzy+q
 FI+EXvBZmkoE3bnFCH/7hMNQCZBMbqeh0sczVJ0NPBT1021s02AttAnJ2GyOhbl9xI4u
 NzOeVqfh5mKamphQVYUXT1VnyVih6XdZP34MWF909zWmxLa6v/DQh4wpSL8kr6RaBffo
 UGKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798528516; x=1799133316;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k/kQm1jbeweBnfxYR3ftaNi4yHyd0Vmiye2eMboi/Ac=;
 b=NgPS9cyVP4GDIifyszwD5su1lM9kkGjtJ4oA99U8s73p82aj2yGOgWkla40WzxYGuZ
 W50T/AcLFyDZgWjolK5e2iIJmYepEHGNiLNuDBGxZmBUlA7/ZPFojPK/73MgyAQYhYLN
 c0FeEBr/ty6VS8qNtw2Q63gjUXSgsTTUE9Aylg+7L9qdpYcmXPiiIy/GpWdaqSYKdg6m
 BqPz+jBH6uz6Ubr8RWW6DM2Q6iwC9GSBIXjyN151l9PBLwQauKmfAQhio4SNvbeIrncB
 Xswj1cbONC4XbZpvvTLFS0v7Si6VaN+xz6eugJaKMxuT5aTlzI5Y6GeO4XCkvh07/H1X
 DY9A==
X-Gm-Message-State: AB4q+uG35jWVLOL1eNuEVG+mXTcC31s4wnrJdwqGytVAVvdjNCaHE2g2
 ereSQzDrmWMKXeA6r6h5hmtREIzJYGDvuRiCFEpMBu0w0ZLZtC59tCxHcvKc+qhv
X-Gm-Gg: AZFdTZcJSvdMvfPSm+pUN/eTtY3G77mBrweLv8nfG7J9ZPXxX5t3g0ZDF7DnJKE5i2f
 Hh42O9Cxancql6QVJ6uF6r/vKjtsyUMrx/dL9tEC7aCZjb4yVRCjwVyyUepFkMHpfWbGt6OHYZY
 2w8QovRebA0UzElufU1yS8F7jI1uI5qqcxMuYmxGZUHDsIHwYy658XCq3k87ROKWpMvDV5e+FFa
 uETw/08XYY/MvOf0i2YMtv+bMLMLazH046Y6bpH0wpXu3laaiiQgx6Aqw+brDyfha4kyos8iRJK
 JhYr205jqEs3L2RY2S8ki2cDRGe6RL0QPNfBzSApmzmyhXk3yxIsEVNcf6fRfC9Ma3+Gw5rtN0L
 GKuMSWlYyXk/xrvDtHHu+KOHpj6CPN9EKZ6adBfZs4gpKEQhlIAWPfMj2HzsXmvX9Y9nhL2AMC3
 z97SHEA1YB0hLH6++Bqt3u96PhEOdcZAuE4L4u3fwZb6Ysk/fHpZX4ICLQeQoYPPuwuOeJ/5nQD
 4rEv5gQKG8Pfzvv5YYLFwfmQmb0cWSESfvy2m/f2gnvyFQnCxuWUIbRDNtSdBvxAoUABOhrQyYN
 pn0GNGCzh3lFMXfH1u8t9MsKCbJgJhSBnvLGwG5k3ZrITtbj4rGqb13/aA==
X-Received: by 2002:a17:90b:5628:b0:3bc:be52:4255 with SMTP id
 98e67ed59e1d1-3bcbe52441amr476166a91.62.1798528516169; 
 Mon, 28 Dec 2026 23:15:16 -0800 (PST)
Received: from archlinux ([2401:4900:8ff2:cc8d:aa1c:fe51:8c1a:7a6b])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6df083f4sm26021012a91.0.2026.12.28.23.15.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 23:15:15 -0800 (PST)
From: Samanyu Goel <samanyu.goel16@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, mst@redhat.com, sgarzare@redhat.com,
 kwolf@redhat.com, hreitz@redhat.com,
 Samanyu Goel <samanyu.goel16@gmail.com>
Subject: [PATCH] vhost-user-blk: wait for in-flight requests before closing
 call_fd
Date: Tue, 29 Dec 2026 12:44:55 +0530
Message-ID: <20261229071455.711987-1-samanyu.goel16@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=samanyu.goel16@gmail.com; helo=mail-pf1-x435.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

bug: For VHOST_USER_GET_VRING_BASE by default, the back-end must
complete all inflight I/O requests for specified vring before stopping.
But the vhost-user-blk export does not do this, and instead stops right
away, letting the call_fd close while the I/O is still running. Notifying
the closed call_fd fails with EBADF and calls vu_panic. Late completions
can touch the used ring and status byte after the queue was already
stopped.

fix: Track the currently stopping queue using VuBlkExport->stopping_vq.
In vu_blk_queue_set_started(), remove its handler, pause the coroutine
using qemu_coroutine_yield(), and wait if vq->inuse is not zero and isn't stopped.
In vu_blk_req_complete(), after pushing and notifying, wake
server->co_trip once vq->inuse reaches zero and req->vq equals
vexp->stopping_vq. Tracking this per queue avoids edge-cases with crash
on multiple queues.

testing: tested with 1,2,4,8-queue qemu-storage-daemon reproducers using
null-co with added latency, and no vu_panic.

resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4871

AI-used-for: researching and understanding codebase, edge-cases for multiple queues, and drafting
test cases for the same.

Signed-off-by: Samanyu Goel <samanyu.goel16@gmail.com>
---
 block/export/vhost-user-blk-server.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/block/export/vhost-user-blk-server.c b/block/export/vhost-user-blk-server.c
index 46c0d303df..bf39fab9db 100644
--- a/block/export/vhost-user-blk-server.c
+++ b/block/export/vhost-user-blk-server.c
@@ -38,15 +38,22 @@ typedef struct {
     VuServer vu_server;
     VirtioBlkHandler handler;
     QIOChannelSocket *sioc;
+    /* to know which queue is stopping */
+    VuVirtq *stopping_vq;
     struct virtio_blk_config blkcfg;
 } VuBlkExport;
 
 static void vu_blk_req_complete(VuBlkReq *req, size_t in_len)
 {
     VuDev *vu_dev = &req->server->vu_dev;
+    VuServer *server = req->server;
+    VuBlkExport *vexp = container_of(server, VuBlkExport, vu_server);
 
     vu_queue_push(vu_dev, req->vq, &req->elem, in_len);
     vu_queue_notify(vu_dev, req->vq);
+    if (!req->vq->inuse && req->vq == vexp->stopping_vq) {
+        aio_co_wake(server->co_trip);
+    }
 
     free(req);
 }
@@ -107,11 +114,18 @@ static void vu_blk_process_vq(VuDev *vu_dev, int idx)
 static void vu_blk_queue_set_started(VuDev *vu_dev, int idx, bool started)
 {
     VuVirtq *vq;
+    VuServer *server = container_of(vu_dev, VuServer, vu_dev);
+    VuBlkExport *vexp = container_of(server, VuBlkExport, vu_server);
 
     assert(vu_dev);
 
     vq = vu_get_queue(vu_dev, idx);
     vu_set_queue_handler(vu_dev, vq, started ? vu_blk_process_vq : NULL);
+    if (!started && vq->inuse) {
+        vexp->stopping_vq = vq;
+        qemu_coroutine_yield();
+        vexp->stopping_vq = NULL;
+    }
 }
 
 static uint64_t vu_blk_get_features(VuDev *dev)
-- 
2.98.0


