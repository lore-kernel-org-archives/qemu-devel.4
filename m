Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54CB606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 08:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trOZmzu1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh0xf-0001kj-CS; Fri, 25 Dec 2026 03:47:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xh0xb-0001jr-Nu
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 03:47:35 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xh0xZ-00089i-CG
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 03:47:34 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b9c5e97dbfso2083753a91.0
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 00:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798188452; x=1798793252; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qiDGs3lIUC1BOVW9aQ5R9/L1RGLAifkcTOGxobUpWDM=;
 b=trOZmzu1NQC3nxOHO84PRsvofEtcHzr79TjhaSmvksnGB7rHMLxA593oVCDEAw/cgO
 Nkd6fJHK3X2wnEd9L57ZTxSNDuAfw8zAwhXTqhnM9P/LC1bpuU6niWtUnUdY2kDz321g
 FNDQi5odEYU/XMOO8ZrRjCy9kVLP2ooTu721MNHc0ifa+7hoHuJ48Hq8nsACDnk5PwKj
 vzgQsj22Ei3dgm7+pmYyL9oU8rAvR+HfSgG2epZYCycYQNv3pqG0smVIfNaKK8ZOrQKL
 qS2MNNHUN1VZPNgy8NWoTP7dQWx33CQqrT/88AC200VenCDTRrvXHjvliQtPCv7gPbUa
 UNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798188452; x=1798793252;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qiDGs3lIUC1BOVW9aQ5R9/L1RGLAifkcTOGxobUpWDM=;
 b=i97nY6B6JjxtHM1ywSuQDGaRQP7F8ksBkJ6SXd6Uga29rwyQ11WcZj8hzyiX89reMv
 movMBksC+tijCzvJGWKcMkjGBilgamfAvt37Yu1ZrHTBeXNOucSjd2WzHnGrB5VXA4vO
 uZTZgpyhenES0MPOGxXyrUbc5XXBZPvjA9ydE1Xi6Qa55uMdPCRhPUtkEwIxWOqQmovU
 GgVsAvDMI3qOsXvcBAOAzzyAXbf2x2iGlSYlMvAeUx98jKejtnbwqJTm1u7WCb+QSjwn
 Q5ffeVoCsrX8r/NpZ+hRmSX01jJfOquMLg+yNwOGl6Lq+kzbu94TNOP80OS7lvY8JwBQ
 3uzg==
X-Gm-Message-State: AB4q+uFFnDAHpfmbaNWUXrLFNDwFEniTv/MHTLik2IrNNvEBCeSBtKop
 WsCGkgBIXsiRF+67Lpt8rw80W1IDvQSMaMFSF2XKUDNqPUSG6wmWzjxy
X-Gm-Gg: AZFdTZdmfhcrXkGJ9cKSQMQBkf0/JW8rds74Tvgy5TIOUA2Afdt/rFzyX47atLurc5B
 EygfhRvVEcknfW9cPoZ3XGC/ENHfvq/rmCUy4kv74v3zS+uXJfzjuNk3WnCfyI/QKDXky+chL2c
 3LI2gLYpzE7L8Jv8npvVaxdJYKYef6XVOtwGW+Lmb5YTxDZTa5OBWwdtFCk+e7EZVKS6LjsOLU5
 YUwPK5OEiCW2ebqB39oS0/Loa4xdJu0Q07rhokZac9imkEjM//iXy4ZbWzukIzwNiSdOL3ojLgU
 tRr+Hn2qO4h6cUH9YYqjS8C2e0tPIaHKbyZpiStBZeJTQAj+AiVpI5U72R94ZaO3tXRNy4I0x2u
 fGM/X51Jxs9uNP+aGcrDrqbI8tOZCeU+fyeb3xdo1yqBVItr3SBwS5f4xs6OaJGbi6tUp8nBDm7
 qWvV2VAVO/rxRolV8uGWkfUtpW6lGYs4QhZAAa+riUouV9H0TbHSpUusB5+xNLpXEfEKv26HtrV
 07gsbVZhYGgAuKEbSkvGZr359shEzNhY1xzRix1EyjekajcVrC94glVAh64fs+mEgfQ0M6AhvuT
 mOxoX7T1JffTNiJxAMNOU1aQb5Dd8sDvKU/48FBbWR/GyQK9FL8je3W9dCIuJUiqePPEAYvCyE1
 VKEt9/qNNMDI6Xa8ykDQOPHZ4N4eWgN7RiHpz792OePyPy6FNia5M
X-Received: by 2002:a17:90b:51c3:b0:3b9:ba83:1545 with SMTP id
 98e67ed59e1d1-3bbbb44e525mr9408044a91.22.1798188451599; 
 Fri, 25 Dec 2026 00:47:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb830e7970sm25442701a91.15.2026.12.25.00.47.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 00:47:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 25 Dec 2026 08:47:04 +0000
Subject: [PATCH v3 1/3] hw/virtio: validate EVENT_IDX and flags in
 virtio_packed_should_notify
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261225-b4-virtio-fixes-v3-1-642e49f5e8dc@gmail.com>
References: <20261225-b4-virtio-fixes-v3-0-642e49f5e8dc@gmail.com>
In-Reply-To: <20261225-b4-virtio-fixes-v3-0-642e49f5e8dc@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
offsets even when VIRTIO_RING_F_EVENT_IDX was not negotiated, and
falls through on the reserved 0x3 flag value instead of failing.

When EVENT_IDX is disabled, off_wrap is not negotiated and reading it
can wrongly suppress device-to-driver interrupts; meanwhile, split
virtqueues already report virtio_error() on invalid event flags.

To fix this, return early based on VRING_PACKED_EVENT_FLAG_DISABLE when
EVENT_IDX is not negotiated, and call virtio_error() on reserved flag
values.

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


