Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF6D606A322
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NSfmTsKJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xghyU-0005Zi-Is; Thu, 24 Dec 2026 07:31:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xghy3-0005Xx-CZ
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 07:31:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xghy1-0000jU-GX
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 07:30:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798115444;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=m05Qb8lwb/cNj+Y2SURk7deunifWcKvhcsk6uKgD7cw=;
 b=NSfmTsKJG7p+culMwCHhPnoNxV0aw3Z/wXPlX+FjkvRk+NTn9YSCSa/RCUoltIg0n3mGqu
 JiND/KXXFE3Q9nWD40DUHNUrTjOfgfTKlGJnj/p7HItzM/aPELriXKlxf98kgFoYo69BBg
 1esjHHOkn99lxPG6Xzovj4mJAgmDCjo=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-553-QhY6q9fBMC-Xp7_HLDWyHQ-1; Thu,
 24 Dec 2026 12:30:43 +0000
X-MC-Unique: QhY6q9fBMC-Xp7_HLDWyHQ-1
X-Mimecast-MFC-AGG-ID: QhY6q9fBMC-Xp7_HLDWyHQ_1798115442
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 191BB1955F49
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 12:30:42 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B121230000E7; Thu, 24 Dec 2026 12:30:40 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 24 Dec 2026 16:30:30 +0400
Subject: [PATCH 2/2] hw/input/virtio-input-hid: add horizontal scroll support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-hscroll-v1-2-5d71d8d68bf7@redhat.com>
References: <20261224-hscroll-v1-0-5d71d8d68bf7@redhat.com>
In-Reply-To: <20261224-hscroll-v1-0-5d71d8d68bf7@redhat.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2403;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=OrOHgDipIeqI1zg3FNNLEkEXDjT2g69wq6Tloa3r8oo=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrLRBn+X3mm2/ylT8J1LT0A5axLHnqx6GlF73tO
 +WZAg4/oyiJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCay0QZwAKCRDa6OEJdZac
 5XCyEAC6Kj45NTtZhMzFR9mvGmnHq9pdhNUVpXS7MipAO9SZMSar6E6upjVtpTkeMl0nHV/WFRo
 zJpsmYa00WWXw8INu1ttRxW/c9y7+awunUxAV2Cg3cgmEZme3trI9b36eg9K/1ZR4Kl2x6olTs7
 xv6qik2tjim9/26b/0jpBCmmCUILL4awJqcmbhzV/1caXH53g2oG6pHxbDGgwmE7kHXGP2zTWK5
 /ZhREx7olxp+yrF41qonHxDSaz4n1+zWVZp5LKk7pw+gib9C6n6zWUUMy0l5cJ2V1c6Uad7H1sQ
 IaznI38JVgBfiXtp+HtJH6NxoJgi+wtsfmDvc2LOGHDzooHpJb4kx//hF43wQN7KHUO9BH6Sc6K
 hDdOim7rNOlbn5OkfzC9Fqa+ZwcYib5CKUT0dYKAkf4WUOb7u3KODEdaujRaXPYAErMeFS6p8IE
 9gdQAwBLqgyDaGbLWcRrNaY8u6cjgL16x8rNYRtnkhU/gov4ubcCI7G2IzPuua4BEDog5Ywf3jo
 jk9AT2G5x9HEXWIxL//iCc/bg2ARdoTgH5HPqXeTUo4r8j1zo4F5kr4lp35U/eKDKUW1BwhVx/M
 XLnT+75NjcmRQab66CPUsGmU3AhZDeRcrmD4NGkf0bqP42YtJbtKxg+X36+CjStBEN1CbEXrkeq
 BqbJkjkp2ImDgFw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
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

Map INPUT_BUTTON_WHEEL_LEFT and INPUT_BUTTON_WHEEL_RIGHT press events to
EV_REL / REL_HWHEEL events (-1 and +1 respectively), matching the Linux
input event convention, and advertise REL_HWHEEL in the EV_REL capability
bitmap of virtio-mouse and virtio-tablet devices.

REL_HWHEEL (0x06) fits in the existing 2-byte EV_REL bitmap alongside
REL_WHEEL (0x08), so the virtio config size and migration layout remain
unchanged. No compat code added, even if the device reports different
capabilities.

AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/input/virtio-input-hid.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/hw/input/virtio-input-hid.c b/hw/input/virtio-input-hid.c
index 37e259c2ad61..351aca02ef7a 100644
--- a/hw/input/virtio-input-hid.c
+++ b/hw/input/virtio-input-hid.c
@@ -103,6 +103,15 @@ static void virtio_input_handle_event(DeviceState *dev, QemuConsole *src,
                     evt->btn.button == INPUT_BUTTON_WHEEL_UP ? 1 : -1);
                 virtio_input_send(vinput, &event);
             }
+        } else if (evt->btn.button == INPUT_BUTTON_WHEEL_LEFT ||
+                   evt->btn.button == INPUT_BUTTON_WHEEL_RIGHT) {
+            if (evt->btn.down) {
+                event.type  = cpu_to_le16(EV_REL);
+                event.code  = cpu_to_le16(REL_HWHEEL);
+                event.value = cpu_to_le32(
+                    evt->btn.button == INPUT_BUTTON_WHEEL_RIGHT ? 1 : -1);
+                virtio_input_send(vinput, &event);
+            }
         } else if (keymap_button[evt->btn.button]) {
             event.type  = cpu_to_le16(EV_KEY);
             event.code  = cpu_to_le16(keymap_button[evt->btn.button]);
@@ -347,7 +356,7 @@ static struct virtio_input_config virtio_mouse_config[] = {
         .subsel    = EV_REL,
         .size      = 2,
         .u.bitmap  = {
-            (1 << REL_X) | (1 << REL_Y),
+            (1 << REL_X) | (1 << REL_Y) | (1 << REL_HWHEEL),
             (1 << (REL_WHEEL - 8))
         },
     },
@@ -409,7 +418,7 @@ static struct virtio_input_config virtio_tablet_config[] = {
         .subsel    = EV_REL,
         .size      = 2,
         .u.bitmap  = {
-            0,
+            (1 << REL_HWHEEL),
             (1 << (REL_WHEEL - 8))
         },
     },{

-- 
2.56.1.663.g77904e546de3


