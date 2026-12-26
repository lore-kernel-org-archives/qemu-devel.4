Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C298606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=bhzECqb1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTxN-0001Vi-Ah; Sat, 26 Dec 2026 10:45:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTwo-0000zP-9Y; Sat, 26 Dec 2026 10:44:43 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTwl-0002jS-K7; Sat, 26 Dec 2026 10:44:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=NhiHzni4ojYZ4FXRWmaJqWQHtuqY/pIKWKLsMNYARJ0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=bhzECqb1NPWmfbKuSwroolfaCRduGwabTxfsd2mLq8izMk3/wQtO5o3MoTB+WbBHL
 zZt6aphchFzT3PBs1ZjCPs5eYGX3p2w06r/au1YsRdYaohj+8CVkJHKgRV3yfJa7yd
 aRO2z3fW8YNDetdl8gYGbwlX8V5fqyu/db0h6ZH7zUngjsalgq4yoxp10JAVFbabLw
 tDL4keLytpA2QP5OQh5J2UHuKXG4kYZTt9qq/Rw9NkPTxb9Z/VJWzySekn8FgiJDG0
 bx/j2ZndhPDV8lU9l2d4C2JU00XqfNTwLbkhzVP41gIJuEZVWvF3Mwe1cAmKcz6XrM
 bcf8fXqHzUCsA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id A7C851F6404;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id A58B34802E3;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 26AA0107B2B; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Wei Zhang <q1969730106@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 62/92] hw/intc/arm_gic: Pass physical CPU id in
 gic_do_hyp_write()
Date: Sat, 26 Dec 2026 18:37:48 +0300
Message-ID: <20261226153825.1140725-10-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Zhang <q1969730106@gmail.com>

gic_do_hyp_write() passes id + GIC_NCPU to gic_hyp_write(), even though
gic_hyp_write() expects a physical CPU index (0 .. GIC_NCPU - 1),
indexes s->h_hcr[cpu], s->h_apr[cpu], and s->h_lr[lr_idx][cpu] directly,
and computes vcpu = cpu + GIC_NCPU internally.

As a result, writes through processor-specific GICH windows offset into
the next list register (GICH_LR<n> lands in GICH_LR<n+1>) and access
other per-CPU GICH arrays out of bounds.

Pass id directly, matching gic_do_hyp_read().

Cc: qemu-stable@nongnu.org
Fixes: 527d296f5d236 ("intc/arm_gic: Implement the virtual interface registers")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5171
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
Message-id: 20261214062604.5171-1-q1969730106@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
(cherry picked from commit 392df8488a9f2d4764657501522313783f538ed5)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index fe757ab1df5..bf872cfc81d 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -2054,7 +2054,7 @@ static MemTxResult gic_do_hyp_write(void *opaque, hwaddr addr,
     GICState *s = *backref;
     int id = (backref - s->backref);
 
-    return gic_hyp_write(s, id + GIC_NCPU, addr, value, attrs);
+    return gic_hyp_write(s, id, addr, value, attrs);
 
 }
 
-- 
2.47.3


