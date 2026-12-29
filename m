Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213DD606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjWHVWom
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWef-0000qR-2s; Tue, 29 Dec 2026 07:50:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSOz-0006tz-L2
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:17:49 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSOy-0001Bo-2h
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:17:49 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-387486ad5abso11385532eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 00:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798532267; x=1799137067; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gwfsNHz4AayyDhwFP4b20yRxscRLB/UCtXr+V9AIkeQ=;
 b=MjWHVWomtTqSBkiKX8HEPqDMFrrnSEcsrqCnQqwBR6Pa6iySn4RLGO3nuXotvD0bAR
 WSEoAH0dCykrw6k70ubmV4NU4pQoW3s7YEnop8zpybqQYpwccKLqNHYbdGrJe0uwGWq/
 MWbiLn5BgM3PJ9TBXb7Y9kUp7nMr7YHFxYQHEHKj3b2nQuVK7mYUV9umyyAoWnoDYwah
 VTjjcBNB7/BLfAWplVHcZciszysGNzz0gCzkYjDysUSBfgJ3qy9f69fS+TeEnkv5oDF6
 VtxTZda6GXnFxg9/x08HROTdS1bnuKpIAae4CE9Y+tto+uMcMfcvMY740cGOVVS/reDj
 RPZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798532267; x=1799137067;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gwfsNHz4AayyDhwFP4b20yRxscRLB/UCtXr+V9AIkeQ=;
 b=Vm7RfRFeGZIFa66NKUYpMVGqSoUp3jNYE26UWVyF3XndgM9jifWNwBdiRWPX9qnSZN
 px3Sj21j1vX+EoctK51WQexRx7WzHK3hmhx7JWuvWJvRNjVRMpjL2uZPgPO0NzQH/mzw
 Spnoj969Z5jmyJbxQDsu3gsvJPK4PorI0/v//Gj5ToubLFoQYKVOqYssoiHMOu5OMKRR
 zH/WbLoyXRpsWAWOoqiiBI6obhFb4xb8RoTElnKje18ukDJKHIGMO+2aO0gAPMHUDs5K
 Pmpr+/uVM5/bpQ1dnNz3GQnd0gYy+XFsyn98CIKfNgc5JdGvOx/cb3HUt6brr2U9C5Sc
 E5Pg==
X-Gm-Message-State: AB4q+uEp2FVeEi4UGGYrFrcmZpDZAugOO3miQuLFKf5XUGYzuUsUFwdw
 kWiS2S3U+l808Hq7eZdF6RGrabyAJgvyJltxvd+sAp9+E5KU7scjyNas+wa13lCtTHVokg==
X-Gm-Gg: AZFdTZdQJoyYGxhsKkF9ye5pzkRsGIdrVMO8PuL2G87JTdJV168TAMCzvyhF0qBR1cj
 dYMNDMJzjXbipk7yJN4Vc4iN5at3NXg6biq0+9VIyWQCXn17bJssHuAZ8Scv5TWgV/otj4POEyv
 3DbHtUu+b+Jc6Mj+XyasxlenGRj4q6ksCymozU3Sl0R1L5s56xhk421CYES8YMZtpHQh1JFcohk
 KW6lemt8wTpjDsvB2n2LxOeZ6i0NiakormnW/al1K0B68L2tg6ZknTQke1HiIeCDEzMKsVrLgRj
 pr0e8uevAl8hf3T8DP9S4GkYr3pOh09qJ9MJLlfnbiXXkawYY3hMpwjypixLh8HrbBogJrINHJD
 EoLSRuW0bbfjB6Uvr9UlYp9yCbh7IqTjJcfc6OLF8w6+5+XTXn9qXbk8szP+zCI9HCMYWvMQ6Be
 umYhYmOGCiOfWZ8iZdQEG3V3dghEGYhD1vMqlwlDmtvhELqAlqIwgIHehJXNegFx+4j76EvnkgW
 KGcIXhfm6oOjhg5JbYb5gGVe7+3pfOLKv/SiMTPOizHYiSdhMncUEGlGqujEUxNM+xq9rWk1THb
 LKXH8j4c7PCT+Oc6HY4ssGw6ikRub2lh3p5utaH/OEBZDz+7Uel5QzBe9HfvQvusVRci2YLcqPN
 8ZmliI27evKV0pwx9GBIaJeRN0t3dSiLFious32p8mja9CHQWIFCDJFrhENqqJ61QV5Htt+fPVT
 5tXV3PIMq2D+Yopg6cpXCXRcmbJSj3HOPBZuXwf3O/MA+A2WiH1TErodUvYheSOWLjeR6TwiwGv
 GwuJeIaAPmaYmkPYW67u1UdM/vcaCw=
X-Received: by 2002:a05:7301:6494:b0:386:cef4:1ffc with SMTP id
 5a478bee46e88-38b277e5e7cmr20762597eec.12.1798532266606; 
 Tue, 29 Dec 2026 00:17:46 -0800 (PST)
Received: from desktop-ukjw9at.dns
 (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm28703528eec.17.2026.12.29.00.17.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:17:46 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>,
 Jason Wang <jasowangio@gmail.com>, David Hildenbrand <david@kernel.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bin Luo <luob87709@gmail.com>
Subject: [PATCH 3/5] hw/net/virtio-net: bind NIC and timers to transport
 reentrancy guard
Date: Tue, 29 Dec 2026 16:17:19 +0800
Message-ID: <20261229081721.457-4-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229081721.457-1-luob87709@gmail.com>
References: <20261229081721.457-1-luob87709@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=luob87709@gmail.com; helo=mail-dy1-x1334.google.com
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

Commit df12999cc8 ("hw/net/virtio-net: Protect from DMA re-entrancy bugs")
switched tx_bh to virtio_bh_new_guarded() so it engages the transport's
mem_reentrancy_guard. Three other DMA-capable paths in virtio-net still
bypass the transport guard:

- qemu_new_nic() passes &dev->mem_reentrancy_guard (virtio-net-device)
  rather than the transport guard.
- tx_timer (when tx=timer is configured) uses unguarded timer_new_ns().
- RSC chain->drain_timer uses unguarded timer_new_ns().

Bind all three to virtio_get_reentrancy_guard().

Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 hw/net/virtio-net.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/hw/net/virtio-net.c b/hw/net/virtio-net.c
index 93bde28b94..aa77c46870 100644
--- a/hw/net/virtio-net.c
+++ b/hw/net/virtio-net.c
@@ -2672,8 +2672,9 @@ static VirtioNetRscChain *virtio_net_rsc_lookup_chain(VirtIONet *n,
         chain->max_payload = VIRTIO_NET_MAX_IP6_PAYLOAD;
         chain->gso_type = VIRTIO_NET_HDR_GSO_TCPV6;
     }
-    chain->drain_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL,
-                                      virtio_net_rsc_purge, chain);
+    chain->drain_timer = timer_new_ns_guarded(
+        QEMU_CLOCK_VIRTUAL, virtio_net_rsc_purge, chain,
+        virtio_get_reentrancy_guard(VIRTIO_DEVICE(n)));
     memset(&chain->stat, 0, sizeof(chain->stat));
 
     QTAILQ_INIT(&chain->buffers);
@@ -3033,9 +3034,9 @@ static void virtio_net_add_queue(VirtIONet *n, int index)
         n->vqs[index].tx_vq =
             virtio_add_queue(vdev, n->net_conf.tx_queue_size,
                              virtio_net_handle_tx_timer);
-        n->vqs[index].tx_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL,
-                                              virtio_net_tx_timer,
-                                              &n->vqs[index]);
+        n->vqs[index].tx_timer = timer_new_ns_guarded(
+            QEMU_CLOCK_VIRTUAL, virtio_net_tx_timer, &n->vqs[index],
+            virtio_get_reentrancy_guard(vdev));
     } else {
         n->vqs[index].tx_vq =
             virtio_add_queue(vdev, n->net_conf.tx_queue_size,
@@ -4130,11 +4131,11 @@ static void virtio_net_device_realize(DeviceState *dev, Error **errp)
          */
         n->nic = qemu_new_nic(&net_virtio_info, &n->nic_conf,
                               n->netclient_type, n->netclient_name,
-                              &dev->mem_reentrancy_guard, n);
+                              virtio_get_reentrancy_guard(vdev), n);
     } else {
         n->nic = qemu_new_nic(&net_virtio_info, &n->nic_conf,
                               object_get_typename(OBJECT(dev)), dev->id,
-                              &dev->mem_reentrancy_guard, n);
+                              virtio_get_reentrancy_guard(vdev), n);
     }
 
     for (i = 0; i < n->max_queue_pairs; i++) {
-- 
2.43.0


