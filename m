Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031E2606A320
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPx5A7SP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfJW-00066I-TQ; Thu, 24 Dec 2026 04:40:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgfJU-00065a-MQ
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:40:44 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgfJT-0005lZ-1X
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:40:44 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f7a7d28898so7788915ad.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798105241; x=1798710041; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HCnn2CwpqKUXHtZtLb5cshL3aNlTe0XiEKpCjXndJdE=;
 b=vPx5A7SPOSuIVzTkc+GwnCvm/+s206KagkgXfADQaxQPtV/fXYk166cik0tT21I9J0
 y6ChYmrDp2R7aaLJDNEdLmdMUEMROlUlKHEQ7AYKeUEbqtxPzWeY/UBXBa4JKHNxJHQw
 oxxITn00BJJVRztE3BbjsOsn50nzPF2v52g/Fy+f4kooicDfI9kKfZxVITWuTmq2NPdE
 WUEabP8QvX/6QZv2a/AdTsz69a6zSLAutzXa+4aI2a2R/RGuF67OyMPak4FJbIY+3UEC
 XxBRRbpqyb6F+aPLhg4FJI5ocKAu8KIn0BjmzYvB68UcSMx0tjextLVo8ddC1/R0O8Qs
 mstA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105241; x=1798710041;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HCnn2CwpqKUXHtZtLb5cshL3aNlTe0XiEKpCjXndJdE=;
 b=mzMLa33RfbsqNVu3nPweS/4kJngPLuWNZrjL8WEs3obLZAlXJ2qFLsGgaN7rCdUvj6
 BDDoW0KAt5YKcBncsSBLT0SNKYeC/R3PCwtd1RI3P9oy4GfohjQK+ZgbNHbavj52sZMn
 7WHkBffXbvArhY0926+nnb2uWmTwO78huVCBZ6NHs5d7Y41LQqLRVhcuL20NQiWVnZ//
 SztXfDykyqVixFITelqnRpZcluyW63TSpQ9c1/+V5Wj7ybJJIfNaHSGdCMh4ZxZJMSyL
 3Z4OkMytpFKDx7eGHRjgpz85PghycgDHJDDEr1lT25p/XasGcq0zuU5ktkClCowpt5cY
 nYHg==
X-Gm-Message-State: AB4q+uG4W1Zyo2HV5giDa2TUWeKDL4o1L05kkV01mI0oZbCIe3BVo6l6
 VVrFOuFWfR1p40IzKxhp1TmdkM6LaM0YtFEi5d8lLKNVi6uDMPLqh383L+pMog==
X-Gm-Gg: AZFdTZc66cUF9FcyE3UxxbgIzXK9gGtQlLnrgzWBonVetF/TVOtSTtgjcpvCegpANce
 aPak5ApMGqUpt31J5/5Fe5JsT/F6krI05oqxRnf5L8oJUVrODSD22zYDvo+0Oowo8VzIOCEWG+K
 OAF55xU3CTD65wy2JTDhg7rizCoo7Y302WekN3SPwfMaaGMrfAxXRTdNm9+V7NLA2ObG+1L3FnX
 Sna6t6OsBWQS3e+JnJDwoJrx5rEPgcXAlBCgo/41oHuzBl3JeKcRkqtHKsjag/67u2Ak9HLRPEg
 IYcuLCeSeT3dF2tjHy4IlmRZMwmk6McH025kkd1owF/+Ila48eNEDyCLQAa2RB9bzMU4ed3u6l6
 mgNhGo43ptD5YujpgfGfWBByCEJlEszHORi+8Kv4oj7ARqHJr4g5u4huXVlEtH2VvLy8ZHXf+T4
 oq1t+8RlY4ooFSPycr/RjdOjNYTATZ0qw6aG1AIOs2YOViAkW13NTRb4LAGKcjAzZVjxvRTzdkP
 8fkX6+I1ocuDlcFdXuqYb1E7h/VR6CQZnpOSgvzZNg7x69zhVa8Eh3Nm5LzZDf+H9aamxPFgDPh
 Lw+oY8ILfCPBkKTfYaXWJ4WJvGRY+b2wiuziLGUOVHWBh/1dlNIWnc9Aa3AnpUo6R/7O+XQuR6K
 p+xrlmeV7C9CfJME4YXYN2ayPtyjDVU9QZbDyHmRLWbDRzfUajYAo
X-Received: by 2002:a17:90b:4c90:b0:3b9:c2b0:864f with SMTP id
 98e67ed59e1d1-3bbbb7c8b8amr7909892a91.51.1798105241195; 
 Thu, 24 Dec 2026 01:40:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b229c3sm27600133a91.7.2026.12.24.01.40.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:40:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 24 Dec 2026 09:40:25 +0000
Subject: [PATCH v2 1/3] hw/virtio: validate EVENT_IDX and flags in
 virtio_packed_should_notify
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-b4-virtio-fixes-v2-1-3ba57d4dc0d0@gmail.com>
References: <20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com>
In-Reply-To: <20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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

Currently, virtio_packed_should_notify() evaluates event suppression
offsets without checking if VIRTIO_RING_F_EVENT_IDX was negotiated,
and falls through on the reserved 0x3 flag value. As a result, a driver
can unintentionally suppress device interrupts when event_idx is off,
or pass invalid flags without triggering an error.

To fix this, skip the offset evaluation if the feature bit is missing
(notifying unless disabled) and report an error on unexpected flag values.

Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/virtio/virtio.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
index 70779fbd56..2f1a6bee19 100644
--- a/hw/virtio/virtio.c
+++ b/hw/virtio/virtio.c
@@ -2691,10 +2691,17 @@ static bool virtio_packed_should_notify(VirtIODevice *vdev, VirtQueue *vq)
     v = vq->signalled_used_valid;
     vq->signalled_used_valid = true;
 
+    if (!virtio_vdev_has_feature(vdev, VIRTIO_RING_F_EVENT_IDX)) {
+        return e.flags != VRING_PACKED_EVENT_FLAG_DISABLE;
+    }
+
     if (e.flags == VRING_PACKED_EVENT_FLAG_DISABLE) {
         return false;
     } else if (e.flags == VRING_PACKED_EVENT_FLAG_ENABLE) {
         return true;
+    } else if (e.flags != VRING_PACKED_EVENT_FLAG_DESC) {
+        virtio_error(vdev, "Invalid packed event flags 0x%x", e.flags);
+        return false;
     }
 
     return !v || vring_packed_need_event(vq, vq->used_wrap_counter,

-- 
2.53.0


