Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9F7606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D4y8w6uc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xghyV-0005aC-MW; Thu, 24 Dec 2026 07:31:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xghy2-0005Xv-L5
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 07:31:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xghy0-0000bf-El
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 07:30:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798115443;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jtUT7f/qn4WbiSsqN7oC9wrnFggoE8hwSF3DTLOwP6g=;
 b=D4y8w6ucSc6u/uBP5Da4QuyipK4VmDaCe+qd5mMfCYzL6PXhilIP2rYsCEQOckDieLUaGo
 xwnGFesyVZHXjp/WTT9RuAbA4b7ZVT2vjQQ7iMWoiyMK+oDk2QFo9Sa4F4mBqsszpPJq5w
 ntdqKG2rNFYp9L98F2wzYqoNu8UDxW4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-471-eLxphQEnP8mMpBLx1aJgcA-1; Thu,
 24 Dec 2026 12:30:39 +0000
X-MC-Unique: eLxphQEnP8mMpBLx1aJgcA-1
X-Mimecast-MFC-AGG-ID: eLxphQEnP8mMpBLx1aJgcA_1798115438
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 30DF7195608E
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 12:30:38 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0ACD21956088; Thu, 24 Dec 2026 12:30:36 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 24 Dec 2026 16:30:29 +0400
Subject: [PATCH 1/2] hw/input/virtio-input-hid: ignore wheel button
 releases
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-hscroll-v1-1-5d71d8d68bf7@redhat.com>
References: <20261224-hscroll-v1-0-5d71d8d68bf7@redhat.com>
In-Reply-To: <20261224-hscroll-v1-0-5d71d8d68bf7@redhat.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2609;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=xM5v0iB8kfF37hbmgsdNgpJSn3ty+AJ/XxgDcrPCwb4=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrLRBnx358UYKg7NtIyYOgEJM7oIJLwXM+PLSKH
 bu21La09zWJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCay0QZwAKCRDa6OEJdZac
 5fx+EACaCMQM2udMs5mnaJcAqP6qfN5waBU7l2y1o7bNeGRBAOlohKK5+Sn01+7y0JPQI4xadma
 4jk0MAw1jgaqTHZndoGZgsLXl9Hy5e4KtqbEnox0bq0rtuSqw/8yTW9XIjkXHFhw8MVrSmROXue
 4NPW1r6uEJz4+VXH/Mwe+DRGAV2NMAH39dl+Ib7CqFbutUAH/0q71Izj/N/dkTP+BkaJjoK8UAJ
 oOPhxFsu/MN5YfNuXH2eABoXQAU9wq8Ue/iNn3EYmnZ6S+yv0rfjDsd9WO9MeAVm2naZbLgRvZH
 TX+XKZs4Gmg9OuBg3hxIu7RmD4HOai898rjHAXCegyyBeridv/ATF+PfqGDzzjgAgu8ulwuzR/O
 dLsN9fJoWVc8Shr58BW0HPAqZigiUmUOCo09EtVCVY4SijH/MB4croNq6nS+zL8CDnMIEcLj4gE
 XD1NGPWurHzuAEcMw3fpixCG0+BaQ5ZEo8e1O23At77Qm/+y++hSvSQDtKfp9fgMbzBxNZUdUwH
 fcmWF7eC2aHsr/dpQqJ5UO9h9fLFGskj3FF8qz4WvH1Oxi8ZwOAjd02VPxYflpnoR8fBaj+UNJX
 q2CyKFymQ6RM19YtPK7uIrU31YvNvL2ugrCC6BeAYgp25vmH0ZAuAbMfX5Mqe/RSIQmUN8mLZZN
 59e6tFscbOcX89w==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -8
X-Spam_score: -0.9
X-Spam_bar: /
X-Spam_report: (-0.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The wheel-button keymap dates from 55a1d80a4103, when wheel buttons
were reported as EV_KEY/BTN_GEAR_* events. f4924974c7c7 added
EV_REL/REL_WHEEL reporting for presses but kept the keymap for machine
types with wheel-axis=false. With wheel-axis=true, the release fell
through to the keymap, so a press/release pair produced a REL_WHEEL
event followed by a spurious BTN_GEAR_* key release.

bb8f84727fa6 removed the compatibility mode but kept the keymap entries.
Preserve the existing EV_KEY capability bitmap, and consume wheel button
releases without emitting an event.

Note that the BTN_GEAR_* entries must remain in keymap_button[] even
though they are no longer used for wheel events. The array also feeds
virtio_input_extend_config(), which builds the EV_KEY capability bitmap;
removing them would change the bitmap and the virtio config size.

Fixes: f4924974c7c7 ("virtio-input: send rel-wheel events for wheel buttons")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/input/virtio-input-hid.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/hw/input/virtio-input-hid.c b/hw/input/virtio-input-hid.c
index 38c338d836c0..37e259c2ad61 100644
--- a/hw/input/virtio-input-hid.c
+++ b/hw/input/virtio-input-hid.c
@@ -94,14 +94,15 @@ static void virtio_input_handle_event(DeviceState *dev, QemuConsole *src,
         virtio_input_send(vinput, &event);
         break;
     case INPUT_EVENT_KIND_BTN:
-        if ((evt->btn.button == INPUT_BUTTON_WHEEL_UP ||
-             evt->btn.button == INPUT_BUTTON_WHEEL_DOWN) &&
-            evt->btn.down) {
-            event.type  = cpu_to_le16(EV_REL);
-            event.code  = cpu_to_le16(REL_WHEEL);
-            event.value = cpu_to_le32(evt->btn.button == INPUT_BUTTON_WHEEL_UP
-                                      ? 1 : -1);
-            virtio_input_send(vinput, &event);
+        if (evt->btn.button == INPUT_BUTTON_WHEEL_UP ||
+            evt->btn.button == INPUT_BUTTON_WHEEL_DOWN) {
+            if (evt->btn.down) {
+                event.type  = cpu_to_le16(EV_REL);
+                event.code  = cpu_to_le16(REL_WHEEL);
+                event.value = cpu_to_le32(
+                    evt->btn.button == INPUT_BUTTON_WHEEL_UP ? 1 : -1);
+                virtio_input_send(vinput, &event);
+            }
         } else if (keymap_button[evt->btn.button]) {
             event.type  = cpu_to_le16(EV_KEY);
             event.code  = cpu_to_le16(keymap_button[evt->btn.button]);

-- 
2.56.1.663.g77904e546de3


