Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC0E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOlUvCBp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWei-0000qd-Lh; Tue, 29 Dec 2026 07:50:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSP5-0006ug-8z
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:17:55 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSP3-0001C7-Mm
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:17:55 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38a2a394335so7947848eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 00:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798532272; x=1799137072; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s2v+CoaCJooGxi/Eh6EWxJrvdi7Pj0sf3rroPJaw77w=;
 b=lOlUvCBpj8BulBVDSEWoN5odOw1j9tZJWKF5dd6jLt2FyOr6Evp6A7on69q+e0T0Uj
 unrn10omhc3dwfj5rpBmjb5vW5LCuQgnytHkwbrXUQG0ozWScNZifUde3kTOxWp/Vu5c
 QtNxx/HCj1x0m4xFpUNWDyAV3EujHfrPVsvndriejEOWzbTCd66KK2QSv/DTRDfvGtOj
 mx6SMLbEdafI+AiJ2F4WLy6cQtvBgnkgdn5rauTBilTAwk+6mKwrE1EnGZ6ClEe/2F8n
 b9INVYnvIUB1IA/H6LxNilcPSygfZ9Z5TkT4Q2T4xJ+DAcbA3Fa114QHkm2ZWbNJsTC6
 y+lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798532272; x=1799137072;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=s2v+CoaCJooGxi/Eh6EWxJrvdi7Pj0sf3rroPJaw77w=;
 b=s/YCXGQbVxGAmvwUpvT9HcDMMlKAOcRXnmhwk3RAtaZC/pyRswfy20nlmZZMVrwwsI
 ZpJO+vkNmlvnwWZvcbRXIZ/goqhjv8+iBkHqvkGIee63g5Q3mRAtfHnv24eL+ICQwoGI
 05KTPSeG346+qCP3Yn+98mr07YEg2fQddFlxBzFS6AVQDZ7x5ZflT5Br2t63R16C23SJ
 xYLiYcPIGiRyTwOrCLL9/oL6RJVGYNtUqK9GksLu/WXUtUy9V7S0JB8EQxSqiIa/dlKy
 0zNL7D8VshplKwN74qrEOhn1j/6Rxq3YC7TRFQ5e59WvxdZN70ItJdfUERx43xHr4Nca
 ykYQ==
X-Gm-Message-State: AB4q+uH2fOBztNOr/n3rE4qADx7ttiy70EPxSOgbspuK3/YnKpfeSFc2
 3CzBlZurvx5g4XJsm6DbHR12OWZbaHgNIShw5gyT3yrEHjWnX5T8R+pLTd8rrr28w87A5g==
X-Gm-Gg: AZFdTZdzDG1LTAzJLfbhlhxtzSxZpZM+L26nVa0YTwsb2p9EhVSlVpNLAABmatd2Rjz
 dwRL1sa84cvGYdJ2Vz4ehI7+ZZ83yM89mfiCGSjlfiYliBz+zNe4IYKzRiJxlZFDmb3MhM7SPkx
 //dhABy/zOdBvxCQsdevN0MQ5W8y2B9ZvVfdB05akTmB++68ZODMgZQyGrE45UO8bQL24olQa0d
 k7BDAfLO0gzbTus10RJ/AvNklXxXIvd5NSHy/93z7vVdc/GxawoQD+m646oSZQvGs8ow0L2QBhp
 3EsOujExlRMgyoRsGrefUgIYULT+Hui+9LEf1RyL+NBQG2upUG8WVPxpgjk74Qldw0znnoxzyce
 f7H8SQtd1xfZt08H7+F9sTrBSJUn5bOGzcVW5U1iC6+ACjmdKXF0O1VnAjatUoEZVgIkutwmEyJ
 vNYcI5U9LIHFp4EmaMqGx5mASqay+4gtAu67vxA43vgW5PZK2ilvOHlUhKsUi+2tVVpmbf0kpaB
 ztHT9Bk7/n68zSts6sQWOpo5B6QMuw24HRyaew9iIA6Sm/rCuIzMPYmN1OZcHltr5C83WIm764F
 GLBqbQmlV0T1KBQoxX31zOf7QhTmjZH7XRZp9i+QPaD0G7UPFHdEU9A5LI4IpVd8TPf/JAoDLVJ
 4vJ3KadrLksVLATYioPCrMup+E+vtPNzVHKzGcx7Ajmfh65AIUr7O0I/Uv2To6xQ3krnSks8ip1
 MGyxfziPcjyjcgYWki7HhLffq+Van8f4Zovg39tPmIY1DDbcR/8/2fIJkDVE5cOS4g4CCUCF89h
 GOm+YuASz7VVoI6NbPaeZbWGW4kPFY=
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id
 5a478bee46e88-38d1d8d9352mr15247108eec.0.1798532271807; 
 Tue, 29 Dec 2026 00:17:51 -0800 (PST)
Received: from desktop-ukjw9at.dns
 (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm28703528eec.17.2026.12.29.00.17.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:17:51 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>,
 Jason Wang <jasowangio@gmail.com>, David Hildenbrand <david@kernel.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bin Luo <luob87709@gmail.com>
Subject: [PATCH 4/5] hw/virtio/virtio-balloon: bind free_page_bh and
 stats_timer to transport guard
Date: Tue, 29 Dec 2026 16:17:20 +0800
Message-ID: <20261229081721.457-5-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229081721.457-1-luob87709@gmail.com>
References: <20261229081721.457-1-luob87709@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=luob87709@gmail.com; helo=mail-dy1-x132d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 07:50:16 -0500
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

free_page_bh currently passes &dev->mem_reentrancy_guard
(virtio-balloon-device) instead of the transport guard, and stats_timer
is created with unguarded timer_new_ms().

Use virtio_get_reentrancy_guard() for both. Because the
guest-stats-polling-interval property can be set before the device is
realized (before qdev_get_parent_bus() is attached), defer stats_timer
creation until virtio_balloon_device_realize() when not yet realized.

Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 hw/virtio/virtio-balloon.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/hw/virtio/virtio-balloon.c b/hw/virtio/virtio-balloon.c
index e47657a4f3..044f3e52f7 100644
--- a/hw/virtio/virtio-balloon.c
+++ b/hw/virtio/virtio-balloon.c
@@ -200,8 +200,10 @@ static bool balloon_stats_enabled(const VirtIOBalloon *s)
 static void balloon_stats_destroy_timer(VirtIOBalloon *s)
 {
     if (balloon_stats_enabled(s)) {
-        timer_free(s->stats_timer);
-        s->stats_timer = NULL;
+        if (s->stats_timer) {
+            timer_free(s->stats_timer);
+            s->stats_timer = NULL;
+        }
         s->stats_poll_interval = 0;
     }
 }
@@ -303,14 +305,22 @@ static void balloon_stats_set_poll_interval(Object *obj, Visitor *v,
     if (balloon_stats_enabled(s)) {
         /* timer interval change */
         s->stats_poll_interval = value;
-        balloon_stats_change_timer(s, value);
+        if (s->stats_timer) {
+            balloon_stats_change_timer(s, value);
+        }
+        return;
+    }
+
+    s->stats_poll_interval = value;
+    if (!DEVICE(s)->realized) {
         return;
     }
 
     /* create a new timer */
     g_assert(s->stats_timer == NULL);
-    s->stats_timer = timer_new_ms(QEMU_CLOCK_VIRTUAL, balloon_stats_poll_cb, s);
-    s->stats_poll_interval = value;
+    s->stats_timer = timer_new_ms_guarded(
+        QEMU_CLOCK_VIRTUAL, balloon_stats_poll_cb, s,
+        virtio_get_reentrancy_guard(VIRTIO_DEVICE(s)));
     balloon_stats_change_timer(s, 0);
 }
 
@@ -876,9 +886,10 @@ static void virtio_balloon_device_realize(DeviceState *dev, Error **errp)
         precopy_add_notifier(&s->free_page_hint_notify);
 
         object_ref(OBJECT(s->iothread));
-        s->free_page_bh = aio_bh_new_guarded(iothread_get_aio_context(s->iothread),
-                                             virtio_ballloon_get_free_page_hints, s,
-                                             &dev->mem_reentrancy_guard);
+        s->free_page_bh = aio_bh_new_guarded(
+            iothread_get_aio_context(s->iothread),
+            virtio_ballloon_get_free_page_hints, s,
+            virtio_get_reentrancy_guard(vdev));
     }
 
     if (virtio_has_feature(s->host_features, VIRTIO_BALLOON_F_REPORTING)) {
@@ -888,6 +899,12 @@ static void virtio_balloon_device_realize(DeviceState *dev, Error **errp)
 
     reset_stats(s);
     s->stats_last_update = 0;
+    if (balloon_stats_enabled(s) && !s->stats_timer) {
+        s->stats_timer = timer_new_ms_guarded(
+            QEMU_CLOCK_VIRTUAL, balloon_stats_poll_cb, s,
+            virtio_get_reentrancy_guard(vdev));
+        balloon_stats_change_timer(s, 0);
+    }
     qemu_register_resettable(OBJECT(dev));
 }
 
-- 
2.43.0


