Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015A4606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkjErPBS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWeq-0000ug-AK; Tue, 29 Dec 2026 07:50:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSOp-0006sb-8d
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:17:39 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSOn-0001Ax-GY
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:17:39 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so11338567eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 00:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798532256; x=1799137056; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LXiFyX3rJkTcbaiIGx/64E3U5aFuVgRj9PRJfn5pwNw=;
 b=zkjErPBS85eLw6wEjXLrOkbDHeeta1puk19qLUwDOZukgVxzBMn1Hml4LQdtnAebJS
 w9VblUpBcCsLMTJ3qcRB5tr98PxXXonI3VzPmMl2U8yhuhuQjtNHBBbYVqJm6VDF/F/a
 FTOqRvGGQ6pFFESyYXI3MAf5b+PW8Sem9N+O03W19TNM8BxA5ii86qqsk5oqFFypxrOm
 CW9Blc+x6pK6zg8eVJB9dHQIfk0wDPkUsUfo3wpqCQGcZAxrG/8ajCkAVbsUtRIV0iwA
 KU6DvpYwlYiCwjlspQQeZl8SecHP3kX3LuqEVtufER2S7wIukCmEhuhJaTgYDJv7VnR0
 7syQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798532256; x=1799137056;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LXiFyX3rJkTcbaiIGx/64E3U5aFuVgRj9PRJfn5pwNw=;
 b=GCLeao05ad50kZkThYI6KfQrPX/yPMtdc+9tAYXH0vrSTXR+YhsgBtdknjOI8jkAnb
 6/4f33+0kYJ967zdRhwGVCv7GvHo5dCBPY6B2qZrlmHI4cg4BR4XiagW5e35rsgW9TM3
 cWmlwW+OyuiaqGV2/+r42HVkUCVk3IoLQ1XOVBLz/JMt5rgVO135LAvXY97NA3aLWYzg
 mifiA61T7b4VRasR0z5beyb8BAHlRLGO0ZxtuZqt3ucip5frA7nDPLPQNM3s/rJjR5XM
 imXvBAJcoMS7H4LQBSkmklLLb314C7+ANcHQd4SUouoINTtu7W4pc1rde/Ns3n3wZUcf
 a3/w==
X-Gm-Message-State: AB4q+uGG8g0HByk7AcljZoc+vC+Gy84vXPP/GV8x8vOUyeSzti+pGDtC
 GMjcDU5BiBDh5AthV0DmSABKtvmyQJyE/4zHxLLt2lunGst6/Mn1925JXsqp3SBJZ1b7Og==
X-Gm-Gg: AZFdTZdE24zA9+woLR25Xi2fchLTr+3HsMa0d+jVzC1jijiUdrz6RPwDHoZx88VFkkN
 XLt14N5aDLzMSTKeJN2YWtCpwwepPkbZE5m70W8sJMEXF11rIaRobVuAyNvdPUo5uCofZuSbnIy
 GThxrHAs5ev6q1Qw0HkDTb8R5m3FW4b3Y/F6nRruv9fsoPF+yYt0I97vKWJ7NV+yD0qKkx59ChD
 2yBVu6zGbXa0v4Bk9iV1/qOUV7LwJmO7ZH/+M9maeFMFEck2FS6Qp3HfCx2++UXWWXX0sNWoXBz
 sKOQN7vHFiK7bB8aeW3wFcT2T45W236+yn5iI6qmUAL0RxUKlnBbGM3MrfhZ1jqvyYrDy7pxroB
 vgJOJQ+JVSsqiAC8CG0p3mOeT052dVsLYU9GbaCzeUo2KuA2HsY2GcL49mUXVSoR0zwQqzQjFmr
 AJEvsR5AvfNVyFZ07BF6KjrcFvhk4bZ6QvixpER1VLypbL2wg4JRxFbCAGCwaybQ94GU+2PN8wP
 RR+8/d7pC//1DMycSCEAjNpXlaKUpWFit6StXFlZt5Eg4X6FtXn4Tp5q84UaF8J79kkC6iHVvHf
 9AwJ8F2pcfF+Wb3SF1EYQVXkr/IhSdRVQWfgQHmPCdTwIz2vDkjevyL6kpBn57r0Hd1f1qCC/bb
 v1Uf5fgWjReiN3QMSE6KzReNH6s9a3wc2t2g+hcGz+kfV7WCtjmITe2Lfr+pdUg/r5ib4S0LEGR
 jbMOiogC907isFV09/Kj4LW029sKXttnuPVKDyd/r8vnHNLG6QGMyEJKRDmMp6AE72NV9z4MKo9
 l9wRb/RspJcQio+WLkH3Cks+NSzM7c=
X-Received: by 2002:a05:7300:434b:b0:389:f0ff:7dab with SMTP id
 5a478bee46e88-38b181e9f53mr33150133eec.1.1798532255930; 
 Tue, 29 Dec 2026 00:17:35 -0800 (PST)
Received: from desktop-ukjw9at.dns
 (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm28703528eec.17.2026.12.29.00.17.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:17:35 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>,
 Jason Wang <jasowangio@gmail.com>, David Hildenbrand <david@kernel.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bin Luo <luob87709@gmail.com>
Subject: [PATCH 1/5] hw/virtio: add virtio_get_reentrancy_guard() and
 timer_new_ms_guarded()
Date: Tue, 29 Dec 2026 16:17:17 +0800
Message-ID: <20261229081721.457-2-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229081721.457-1-luob87709@gmail.com>
References: <20261229081721.457-1-luob87709@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=luob87709@gmail.com; helo=mail-dy1-x1331.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 07:50:15 -0500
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VirtIO devices sit behind a transport (such as virtio-pci) whose
DeviceState owns the MemoryRegion and its mem_reentrancy_guard.
Several virtio devices need to pass that transport guard to
qemu_new_nic(), aio_bh_new_guarded(), timer_new_ns_guarded(), or
millisecond timers.

Add timer_new_ms_guarded() alongside timer_new_ns_guarded() in
include/qemu/timer.h, and add virtio_get_reentrancy_guard(VirtIODevice *)
in hw/virtio/virtio.c. Taking VirtIODevice * and casting via
VIRTIO_DEVICE() in virtio_bh_new_guarded_full() also catches child
devices (such as VirtIOSerialPort) that are not direct children of the
virtio transport bus.

Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 hw/virtio/virtio.c         | 15 +++++++++------
 include/hw/virtio/virtio.h |  2 ++
 include/qemu/timer.h       | 24 ++++++++++++++++++++++++
 3 files changed, 35 insertions(+), 6 deletions(-)

diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
index 70779fbd56..873efc1674 100644
--- a/hw/virtio/virtio.c
+++ b/hw/virtio/virtio.c
@@ -4725,22 +4725,25 @@ static void virtio_register_types(void)
 
 type_init(virtio_register_types)
 
+MemReentrancyGuard *virtio_get_reentrancy_guard(VirtIODevice *vdev)
+{
+    DeviceState *transport = qdev_get_parent_bus(DEVICE(vdev))->parent;
+
+    return &transport->mem_reentrancy_guard;
+}
+
 QEMUBH *virtio_bh_new_guarded_full(DeviceState *dev,
                                    QEMUBHFunc *cb, void *opaque,
                                    const char *name)
 {
-    DeviceState *transport = qdev_get_parent_bus(dev)->parent;
-
     return qemu_bh_new_full(cb, opaque, name,
-                            &transport->mem_reentrancy_guard);
+                            virtio_get_reentrancy_guard(VIRTIO_DEVICE(dev)));
 }
 
 QEMUBH *virtio_bh_io_new_guarded_full(DeviceState *dev,
                                       QEMUBHFunc *cb, void *opaque,
                                       const char *name)
 {
-    DeviceState *transport = qdev_get_parent_bus(dev)->parent;
-
     return aio_bh_new_full(iohandler_get_aio_context(), cb, opaque, name,
-                           &transport->mem_reentrancy_guard);
+                           virtio_get_reentrancy_guard(VIRTIO_DEVICE(dev)));
 }
diff --git a/include/hw/virtio/virtio.h b/include/hw/virtio/virtio.h
index 27c5fe3a6b..fcd1d47ede 100644
--- a/include/hw/virtio/virtio.h
+++ b/include/hw/virtio/virtio.h
@@ -689,6 +689,8 @@ static inline bool virtio_device_disabled(VirtIODevice *vdev)
 bool virtio_legacy_allowed(VirtIODevice *vdev);
 bool virtio_legacy_check_disabled(VirtIODevice *vdev);
 
+MemReentrancyGuard *virtio_get_reentrancy_guard(VirtIODevice *vdev);
+
 QEMUBH *virtio_bh_new_guarded_full(DeviceState *dev,
                                    QEMUBHFunc *cb, void *opaque,
                                    const char *name);
diff --git a/include/qemu/timer.h b/include/qemu/timer.h
index 20978e0f2e..75567232cd 100644
--- a/include/qemu/timer.h
+++ b/include/qemu/timer.h
@@ -630,6 +630,30 @@ static inline QEMUTimer *timer_new_ms(QEMUClockType type, QEMUTimerCB *cb,
     return timer_new(type, SCALE_MS, cb, opaque);
 }
 
+/**
+ * timer_new_ms_guarded:
+ * @type: the clock type to associate with the timer
+ * @cb: the callback to call when the timer expires
+ * @opaque: the opaque pointer to pass to the callback
+ * @guard: A guard set when entering @cb to prevent reentrancy into
+ * the device.
+ *
+ * Create a new timer with millisecond scale on the default timer list
+ * associated with the clock, guarded by @guard.
+ * See timer_new_full for details.
+ *
+ * The timer returned must be freed using timer_free().
+ *
+ * Returns: a pointer to the newly created timer
+ */
+static inline QEMUTimer *timer_new_ms_guarded(QEMUClockType type,
+                                              QEMUTimerCB *cb,
+                                              void *opaque,
+                                              MemReentrancyGuard *guard)
+{
+    return timer_new_full(NULL, type, SCALE_MS, 0, cb, opaque, guard);
+}
+
 /**
  * timer_deinit:
  * @ts: the timer to be de-initialised
-- 
2.43.0


