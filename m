Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A41606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlrLiknp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWeg-0000qU-PW; Tue, 29 Dec 2026 07:50:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSOu-0006tH-0d
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:17:44 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSOs-0001BF-Ij
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:17:43 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38d03109f4cso4318312eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 00:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798532261; x=1799137061; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DCJSuqzfftlxtrusdKUFDXs5b0vA+KNJupNieCjmD+U=;
 b=OlrLiknpMWFiTMu+slr7onubCwwC9vtChiA8Ojjr9wPePCC6gK6a25EfxtDYALFRV3
 j4ld0IPAA7zdRg02wgti4iNs0RhZc6YlhPZX2AOaZmeWP3gA+DXXU6t0J5ZtbN5Bwc7D
 CGmmR453k0Fl4HL31mXdLbsmIWlXl9nk+241mEV1K6/PkxVfju3h7Ohdw6WFEs6yGYg3
 h9fuS11/6655oBQzHQnNIFioBfQywlABbE9vrCGyuKJaoLsc3VDscj8kdndYjT6zxKAg
 DAM4fme53xrfdNuG89q5ibk7FLlteruopR1NVWbrj+8xrdhone6Nu+/DoGauy0DXFuPd
 1Xew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798532261; x=1799137061;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DCJSuqzfftlxtrusdKUFDXs5b0vA+KNJupNieCjmD+U=;
 b=IyYCpl0cw3G4TmNbD0dRMoV6hJ5I4naOV5KDnmHe//cR5ysRIdKSxyRqA7uVLdWZUd
 RGLUaI2bSInWcejSGbkJ5WmWMj5y2gjjIKx7rxlTiinyAoivdk4LO0uQ614dEz+2eCre
 LYlFNttuldQ8V6M0NFzdUFD2R7u88nEqvIVCZPjGKEAopyhOzmgmPLavpn8XQQOYlx/J
 8Sb3C+9RISh7mMv0A2PfAboGRwQBtKB6XrYpwF0PlGxQxSZGZl/sGqJ8ay39pxdBgAIl
 Uh3RQ4dfQQl+yiTNTjPotfS5y7cXelG1MwB/e75AXskil48NdcMLcWRCLS8MRrXWSu+7
 QIYg==
X-Gm-Message-State: AB4q+uEMXbKZAw5Q6ZwFRuIPzB62JbLrFYfFIoBC2rpZN1SQx1daAuNM
 JZ82qXaM7DxjNoma44oejv8U6QDYZAEq0vbk5uosBGWPKm1I8BX0ZghVWV7yDJUE1pko/g==
X-Gm-Gg: AZFdTZdDq0O15zWn52lCZ4XrgJ2mjZdpccXCBEyeF6973Upd0YhU66hi5dJ+rvo7Px2
 Wv9Oqs2R5AibdGY5qSIVI2mJBJEYToBkqzpKI1R+w2y5VI4NsZ2F0hdbN+eqoKEb4QWiMhoaCXd
 E4cO+eY1TaWZWWIsd/SGU0gFlOnHdaQ7r3MEJKT7mBftWmcI7yw/mHl6mLyBLEunhW+HjxtXsAW
 6Bn3hTn7+dsfdo4F5RL+EJMUErjCcEwmcaSPVASwsMfY4mpJ+UEjebHen/RzSNyVZSrQtPx1R52
 xYrQms4ufngLZpeIFdfthIeeRVxryM2KQ04PZUwACAeG+BXHocbdz2J8btodY6oucaebMvc53CG
 4NUL4q8VMCCXdynvln78jHefZE1MaKg+XjMt+10m3v+Qr6G0dO9ly0nu80x+0fi7Ok2YpIslyLB
 9637LeToUxQO3eqcHOgzQxkkpG1byw4A0E+lsvN9NB9b4L5E9G+v7ZDHmHeqnBJnB7cIQ0I6qEe
 SFLgnhjYWeqEBgtygEy1/emsAj5nQf0jcD7M36DbBwBcliL0VHkePjMrmgOEVS7RwBqotOD5y6C
 jnGDNvlCLayQmHqtUuUj65OxYQb/vUvW00I5MYug8KoPjQbraIy/JPk56S1s4hjvXh3xgvEtmuy
 W0X41wa2h3xfguspo12dJ/bRXYHI9CCEzsDYenVeurDUY0rIKcolse6SQ88jWbUUbf2GoneEEAX
 0/xvVIvOV3JJB2zJNZNEGqMuOkRunLLQo3z3jFdL9w2spODnQRoijEdAIMiMz5bBxkHw00WwZmV
 JV79+kfSrdIA5VxCt1lK3gpSuya1vA=
X-Received: by 2002:a05:693c:a8cd:10b0:38d:3b1c:2c61 with SMTP id
 5a478bee46e88-38d3b1c36b9mr11542248eec.32.1798532261143; 
 Tue, 29 Dec 2026 00:17:41 -0800 (PST)
Received: from desktop-ukjw9at.dns
 (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm28703528eec.17.2026.12.29.00.17.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:17:40 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>,
 Jason Wang <jasowangio@gmail.com>, David Hildenbrand <david@kernel.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bin Luo <luob87709@gmail.com>
Subject: [PATCH 2/5] hw/char/virtio-serial-bus: bind port BH to transport
 reentrancy guard
Date: Tue, 29 Dec 2026 16:17:18 +0800
Message-ID: <20261229081721.457-3-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229081721.457-1-luob87709@gmail.com>
References: <20261229081721.457-1-luob87709@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=luob87709@gmail.com; helo=mail-dy1-x132f.google.com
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

In virtser_port_device_realize(), dev is a VirtIOSerialPort attached to
VirtIOSerialBus whose parent is VirtIOSerial (virtio-serial-device), not
the virtio transport (e.g., virtio-serial-pci). Passing dev to
virtio_bh_new_guarded() therefore bound port->bh->reentrancy_guard to
VirtIOSerial instead of the transport whose MemoryRegions are checked
by memory_region_dispatch_read/write().

Pass DEVICE(port->vser) so virtio_bh_new_guarded() resolves the
transport's mem_reentrancy_guard.

Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 hw/char/virtio-serial-bus.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
index cfc48fc1d4..c67fff88bb 100644
--- a/hw/char/virtio-serial-bus.c
+++ b/hw/char/virtio-serial-bus.c
@@ -1050,7 +1050,8 @@ static void virtser_port_device_realize(DeviceState *dev, Error **errp)
         return;
     }
 
-    port->bh = virtio_bh_new_guarded(dev, flush_queued_data_bh, port);
+    port->bh = virtio_bh_new_guarded(DEVICE(port->vser),
+                                     flush_queued_data_bh, port);
     port->elem = NULL;
 }
 
-- 
2.43.0


