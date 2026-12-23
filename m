Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92692606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VbJiIAgM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgRJc-0000Fz-T9; Wed, 23 Dec 2026 13:43:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xgRJN-0000Bq-Vg
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:43:43 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xgRJL-0002bJ-TN
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:43:41 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4ec69f21c42so1560229f8f.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 10:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1798051417; x=1798656217;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PD58cR1CQ3WV4ZEErF6P1ad/74gswr4hHqrZ8OnVMWM=;
 b=VbJiIAgM9Eur8p84Y6pzH7WAUEUifeSImW06Us5/iOyo+rYbjmMrsDLliBoVp50Iny
 j7alohRAy1VBw9r0dph5jVFed/NoX5O7BkNwPtGitOBTk4rG2bMPzCAUeBZO+vgCsD4/
 Hr7XPxXLlFkh1WkvGIfXYR/wvb1QmjwnUZLN0aElq44HicfyehhHxXs8NezIiURyAGZt
 E/fLT8cl+IjnJ0bMMRLPvvvcKYfZNg2aRQd7MjzKvJEbmB665LKZkjUl0NNcSOKFJ2AD
 fPCmbdRsw1im+qSZCYHi2yLov3a5O8JUdnOv//TCmucPLJMMohNLH2Mx0ijmHcHYZxYM
 sThw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798051417; x=1798656217;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PD58cR1CQ3WV4ZEErF6P1ad/74gswr4hHqrZ8OnVMWM=;
 b=fq85N1czPB+O87UGkszV0oFotW9UiTRXLAJ8x+ZDuBg3eR1+a4JyjJ10x94S74t0VA
 CjV2OU8Gdf9V1mWlQQgNaFEz92pkD4d2sq0bXCVryjylLRQdmC/8G7agsCahvBZMNX4G
 Jdcaif+yRw9pRPBEbgEIOK7hcd1Utq0Gz+l6YedoUlU3oQn3mM3zYdSnLZxkZJUZxdR9
 AoG7KYrFMshkiSszHzGbdHPBxhCzY6cjW5erlS2S59Kno4JRm5Rtm7AEqHXT6Ytqa4YY
 vvNGN3joaUrJ4d0AUXhzvKi1n9BmUGsRkBu56sd0Seb77hBJr8fX7cwZLKxanhsov1g9
 GTHQ==
X-Gm-Message-State: AB4q+uFGjm12TWtGhF35QqgVgKTrhknMfTveIPSdPM5xuLup1qABdte7
 PthC6CS4/3EE4zZbcq6rsD+5xs4Z8KPVx6bOGlGut6IKUQVl+ySYtlKHL8gs565x8WlU3J6q+yN
 CQCe0TpdL
X-Gm-Gg: AZFdTZeXmJppdZ+ADatmr3oavcwDgBqtY3mzaX0pLvcckMqFrQcen+kZaL72uskBqU7
 0vbxjwwvgCT9m0ACOhgQZ7yYGmTkv45/MkvNwS8E3ZwVfWGdAZ0O/Fus8UUXilemdpZDjOxJilM
 t0XFmjjO8mK0zkBc5uL5wRYFOa6xpKGjepOSwP/OUnjAzy/81Ea7ajKUG/cMRMpdyHBn+bGRWXD
 l2TY4uvgyWmnldmOc5+5DgqIZzluGQRJS1pGKZeUk7GzJWOvlUwtdLYdFMGslhGkyD4rnNLj8tF
 4sGFCHgEgWsMrQiGkLlYEJCC91aG1bbr80z3e/Jvpja4hCD4cWpZ9NMGun36SjBS1BqmjD+HN94
 rS9iEN2DFsewKhKk+xM1yJet4ZzjSKHgD4g2M+h8K6WCbJ3s5ama63KkYEwVUK9GtOqmtDeM8Y3
 wduGFUxMX4sQQZ9sNlZQneAhvKwvnZ3q3aO3RaQcrKKK2T0zyJTtR2rmdMhtAh2pvpdw7trs0PT
 L8I98IZz12xr+zZod4CWZiA4xtIctHF5RrjTwhYJPaqJ84NrIw6DXT9ZgwsMAV1ixirAb7ngngN
 GIZcAyMrqR7hOpapQJBrT3orI8ksYIEW/qkqkhgpEiLU28hgFCKaYzqF3xNduEuorpHylagS7yB
 QxPILoNO++J3NbX3649zpz4sJo5rACXDl9dDAhQ==
X-Received: by 2002:a5d:5887:0:b0:48c:67d6:a87a with SMTP id
 ffacd0b85a97d-4f00dee9147mr11017067f8f.32.1798051417265; 
 Wed, 23 Dec 2026 10:43:37 -0800 (PST)
Received: from alex-t14g7.lan
 (p200300cf57139e0056a89d846219f903.dip0.t-ipconnect.de.
 [2003:cf:5713:9e00:56a8:9d84:6219:f903])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1392ffdd5sm10459080f8f.51.2026.12.23.10.43.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 10:43:36 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: qemu-devel@nongnu.org
Cc: Keith Busch <kbusch@kernel.org>, Jesper Devantier <foss@defmacro.it>,
 =?UTF-8?q?St=C3=A9phane=20Graber?= <stgraber@stgraber.org>,
 qemu-block@nongnu.org, Klaus Jensen <its@irrelevant.dk>,
 Alexander Mikhalitsyn <alex@amutable.com>, qemu-stable@nongnu.org
Subject: [PATCH] hw/nvme: clean aer_reqs on controller reset
Date: Wed, 23 Dec 2026 19:43:34 +0100
Message-ID: <20261223184334.176298-1-alex@amutable.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=alex@amutable.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We should clean n->aer_reqs upon NVMe controller reset, because
at this point SQ/CQs are freed and n->aer_reqs contains a bunch
of invalid pointers to NvmeRequest objects.

This wasn't a problem, until I've added a migration code, now
when restore is issued on a machine with non-clean state, migration
code fails with assertion:
vmstate.c:312: vmstate_load_next: Assertion '!auto_alloc || *pptr == NULL' failed

While at it, I've also added a trivial change to ensure consistency
between number of elements in n->aer_queue and n->aer_queued counter.

Cc: qemu-stable@nongnu.org
Related: https://gitlab.com/qemu-project/qemu/-/work_items/5197
Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
---
 hw/nvme/ctrl.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
index 5755aad1fa..2dcad507c7 100644
--- a/hw/nvme/ctrl.c
+++ b/hw/nvme/ctrl.c
@@ -8129,6 +8129,7 @@ static void nvme_ctrl_reset(NvmeCtrl *n, NvmeResetType rst)
     while (!QTAILQ_EMPTY(&n->aer_queue)) {
         NvmeAsyncEvent *event = QTAILQ_FIRST(&n->aer_queue);
         QTAILQ_REMOVE(&n->aer_queue, event, entry);
+        n->aer_queued--;
         g_free(event);
     }
 
@@ -8145,8 +8146,9 @@ static void nvme_ctrl_reset(NvmeCtrl *n, NvmeResetType rst)
         }
     }
 
-    n->aer_queued = 0;
+    assert(n->aer_queued == 0);
     n->aer_mask = 0;
+    memset(n->aer_reqs, 0, sizeof(NvmeRequest *) * (n->params.aerl + 1));
     n->outstanding_aers = 0;
     n->qs_created = false;
 
-- 
2.47.3


