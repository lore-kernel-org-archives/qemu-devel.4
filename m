Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E86606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSbTnujP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWem-0000rD-DK; Tue, 29 Dec 2026 07:50:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSPA-0006vQ-A4
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:18:01 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSP8-0001CX-PV
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:18:00 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-386bd881d39so9540974eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 00:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798532277; x=1799137077; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tIgzyRCeTQ4mME8LwGPP8PsIA5Uxi8tdBWK0sott8V4=;
 b=HSbTnujPe85PwlqUmY8kpGZ526OScm6/0gaa8VsrxlFHB9aWagONWbzllFgi4dofY7
 iL41vA3EqlzzRS9yZYaNvYRgtQjG//OPrz3WaokCbQgjklKWSD+LxlnWwKWp9JWFavRd
 eBTUanGE3PdzK+sy9AnA+oDjtXVcBDHnkh9gaXf4MJjIV79zWAchR55E+5wt9COd1RAc
 Oo8VvBN7r4jomsZuScffDwIzJ3Kui/SAyPaaPJnCBQtpS3VxyF0Ht0D76ON8ANhdt/TU
 ugdST2L5xdu4Vph5WnQSVdlj6+X1AzfWQ6OBnb7XOJJVfSqKWmXLe4P+bmHTBJQ26+b7
 Kmow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798532277; x=1799137077;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tIgzyRCeTQ4mME8LwGPP8PsIA5Uxi8tdBWK0sott8V4=;
 b=Z8Bc7xxZ8dyAsLHIWcn0ddvxRScfJBmrKjUzQWB3GNbZ2PeYVI5K6CBOnQiEUyV24O
 oxTs6+wzZrnlZCQIauVad/QVq2LueRYz/Aryhj52wqArunew+MCEMkfa4Mk1fU6ceCWg
 OWcPFI3lGzvkDQSZreg4UWw9i4dCyY3TlMWWIDMur1Bowp3EY7tno0iSg+7AC1wdbA0I
 PBDEHzMwPtpEGJpDLKrjfbS8pdKBJrxQB+QPgFqnfLuWHaYbS4ixSybGJTWRE08is5f1
 afK5maGaFt5xTzN76zAuEIQN2Cx6AhfuKYAyrsxMcq4kbRSRY6qahn/war7ynBoXGn2R
 j5gg==
X-Gm-Message-State: AB4q+uGdCEchaFTAUyItF7nk7pw2Ec6EpdDIfkUTUSqhfTshRd6w/ZFy
 IMQTmqrDCV36jekY3z+WmQRekVpPRFYPUYOkw3SX0nhSIM5JJJTlMnCkhOLYPl4IwPZuGQ==
X-Gm-Gg: AZFdTZdhd1ixEAumYgzJGcPhFsa1l4xBjqlWs8lAdY6OEGM1C4lC+e/tdMNbDp6ftOt
 bHFAqkjYObch44YBBh3+WeXyOvffyvMkdPQCjQX4ZxbUhtWB+C6IWBonNitnR+PW5uqbhMJ/ODf
 gqnp03HJR+izWMzMcLl8H89Vj4lACo0f3Fn7Aa1l3noBX7wSKAyxb+Fxsx+ts6660hHSmNcOuNg
 Z93YQOPHfSjGEmBHDIL9d74EdN3GO1o0Q0ZQwbivAZFVVUFwKIpr59wSZnabjDTh+tMzkg2c8Ty
 0wubTtHa2ABph2IoDFgo8Lz3kHTkA3+mzkZIN60FSFHw4EyjcR8YO8cLVIJHctmr0Q5MeNqmY3s
 EWCOfRwRwztRI5oB9OHmTL7q0/GyBfSO6KTI6y5V5GZfZ0IoRbchN2lejT/4Sb78XY0VK6td2CE
 BBjqgrGrMAAX5vuo+BQ99j5dBY4jgljNmOFD6tmY5PQJuob7ZVOU5f0R21qAGRCebbAjmtdMI5D
 VuJV/AoLNyrfS9wnKDCeA6xafg75d8ebmyK5W3r+ZrVDmuMRUOre0bCg93EvoS9eM4xyQvhCRfn
 wxp/f0nwGpHJIVKjNkcoJGkpWszK4/srRPVsXT7K8iM7/19MhyGc8jQUxy79iXxOjQzDDgG3JVK
 5134lcseLQ+zBlIddL+btdcpj0P3TPbJJ2NtZN/OCSZT01Wn+Spq98h9Tgsvc5fQ6GzBcuc1Nq8
 BqjaCGd3QR9mDxYWLt3f0SFxaNrogvoDskY8fU8VUH9WXIYtZU6f5N2AAQAd4fXHuuADdNqsvjb
 n8mRyCsFp00xKLx2cEfZ3EYDLOF6IWn
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id
 5a478bee46e88-38b278d04fbmr33557826eec.22.1798532276991; 
 Tue, 29 Dec 2026 00:17:56 -0800 (PST)
Received: from desktop-ukjw9at.dns
 (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm28703528eec.17.2026.12.29.00.17.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:17:56 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>,
 Jason Wang <jasowangio@gmail.com>, David Hildenbrand <david@kernel.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bin Luo <luob87709@gmail.com>
Subject: [PATCH 5/5] hw/virtio: guard virtio-iommu and virtio-rng timers
Date: Tue, 29 Dec 2026 16:17:21 +0800
Message-ID: <20261229081721.457-6-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229081721.457-1-luob87709@gmail.com>
References: <20261229081721.457-1-luob87709@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=luob87709@gmail.com; helo=mail-dy1-x1329.google.com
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

virtio-iommu's cmd_timer and virtio-rng's rate_limit_timer invoke
virtqueue processing from QEMU timer callbacks without engaging the
transport's mem_reentrancy_guard.

Switch both timers to timer_new_ns_guarded() / timer_new_ms_guarded()
using virtio_get_reentrancy_guard(vdev).

Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 hw/virtio/virtio-iommu.c | 5 +++--
 hw/virtio/virtio-rng.c   | 5 +++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/hw/virtio/virtio-iommu.c b/hw/virtio/virtio-iommu.c
index 98933ce3c1..d48f746d38 100644
--- a/hw/virtio/virtio-iommu.c
+++ b/hw/virtio/virtio-iommu.c
@@ -1450,8 +1450,9 @@ static void virtio_iommu_device_realize(DeviceState *dev, Error **errp)
     s->req_vq = virtio_add_queue(vdev, VIOMMU_DEFAULT_QUEUE_SIZE,
                              virtio_iommu_handle_command);
     s->event_vq = virtio_add_queue(vdev, VIOMMU_DEFAULT_QUEUE_SIZE, NULL);
-    s->cmd_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL_RT,
-                                virtio_iommu_handle_command_timer, s);
+    s->cmd_timer = timer_new_ns_guarded(QEMU_CLOCK_VIRTUAL_RT,
+                                        virtio_iommu_handle_command_timer, s,
+                                        virtio_get_reentrancy_guard(vdev));
 
     /*
      * config.bypass is needed to get initial address space early, such as
diff --git a/hw/virtio/virtio-rng.c b/hw/virtio/virtio-rng.c
index ba80138179..bfe7195c52 100644
--- a/hw/virtio/virtio-rng.c
+++ b/hw/virtio/virtio-rng.c
@@ -221,8 +221,9 @@ static void virtio_rng_device_realize(DeviceState *dev, Error **errp)
 
     vrng->vq = virtio_add_queue(vdev, 8, handle_input);
     vrng->quota_remaining = vrng->conf.max_bytes;
-    vrng->rate_limit_timer = timer_new_ms(QEMU_CLOCK_VIRTUAL,
-                                               check_rate_limit, vrng);
+    vrng->rate_limit_timer = timer_new_ms_guarded(
+        QEMU_CLOCK_VIRTUAL, check_rate_limit, vrng,
+        virtio_get_reentrancy_guard(vdev));
     vrng->activate_timer = true;
 
     vrng->vmstate = qemu_add_vm_change_state_handler(virtio_rng_vm_state_change,
-- 
2.43.0


