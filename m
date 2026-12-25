Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F1D606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 16:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MeEVJCKl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh8br-00049P-FD; Fri, 25 Dec 2026 11:57:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3dZouawoKCsQkvo7s5kxy5qyyqvo.myw0ow4-no5ovxyxqx4.y1q@flex--alexivanov.bounces.google.com>)
 id 1xh8Cy-0000Xf-1U
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 11:31:56 -0500
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3dZouawoKCsQkvo7s5kxy5qyyqvo.myw0ow4-no5ovxyxqx4.y1q@flex--alexivanov.bounces.google.com>)
 id 1xh8Cw-0003fx-G0
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 11:31:55 -0500
Received: by mail-dy1-x1348.google.com with SMTP id
 5a478bee46e88-38abcd4209eso5967501eec.0
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 08:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798216311; x=1798821111; darn=nongnu.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yqQQGfRedQamJjA1OScSVRzRpjHzGSERSzGEPb6/dsc=;
 b=MeEVJCKlETR4B4Ol43nDVs2W2iJJlYgX3HpcgWfjETnL3IZuU58YKtNESyoP3nEdxX
 Sa9wd1lC/5N2/mtN8IjfRkpG1bNYzKB7hLXJHbvvAw+WvkloI9RMYQZcDAyryhy/1FNk
 MFWuiQlGqXOsC4dvHmdVWD5h6ZaVzM3p2FK6LCxTmhdRCR4J9hDQo6SyYg94kEPWTctL
 boarub6IaPPR6MnHWyPx7p9vgoPGk+TR7EH2SZz9798NOH98PIzlosILFJaLvg6gDSx2
 gjsyb1OheuQgEE/ivDqmcDa5KtCw5xBETZnNgytJrSOp7IzttE7KEmDT3PKy3ydCo6QE
 3OvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798216311; x=1798821111;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yqQQGfRedQamJjA1OScSVRzRpjHzGSERSzGEPb6/dsc=;
 b=EiSzGc8H+BQ5IZiLfEkpnNLff5MUNOhc9AywCjN6wf51PkP0Tl9SnViqBvM9VeGlMA
 De8iWuMjV84ztZUAvGivhg0TnhqbpJx+DTHCaBLK0LhpYq31mnZTFhKdIDQqsGzjzxFk
 jbv6E+FikgE1MDsE9QDTj6KGar5btRc73FdUylrCH/hhgekckH4FZswLBIdkg11LnK1E
 PAuPfwfysOg9fvuWOODoRTCXc8csZ5GWjnHjrEBhfW5UIvW/F7U5IAeIi3lqluH8XWUo
 6q0hYPmKHk2k1FEIySxrODNEt8Qw36JF8hoeVjprGVGE2fz1s/+gEAsDTBmMEiVnc7c3
 AX6A==
X-Gm-Message-State: AB4q+uHofQQlDKp4LOmbDAxLraeopSdDaHymgGybdqv7cwNKgynEeNSm
 CD3t3MgXS56X4uxdHA7zZEXQ76Npo3xCL1MWbhgiXhkuE9XohTKzgt5J3YfpQPnBD2mwuLZ5wQt
 IFM3bUxoNQdCzeKKZumBjNqHjdXywqYKMgSo6TIkKc0//ilyWwyOiTOsxnlTmWuRYyCQROROSll
 u7H2YzDhEL9eGasdL9h1iPxPTe7BAclbdURHt/5d27v7qfUpQoA7BQ1AhL
X-Received: from dlgw33-n1.prod.google.com
 ([2002:a05:701a:cca1:10b0:1c3:b739:260a])
 (user=alexivanov job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id
 5a478bee46e88-38d0d545ebfmr11893020eec.29.1798216309912; 
 Fri, 25 Dec 2026 08:31:49 -0800 (PST)
Date: Fri, 25 Dec 2026 16:31:35 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261225163135.3822200-1-alexivanov@google.com>
Subject: [PATCH] accel/tcg: fix counter underflow in victim TLB accounting
From: Alex Ivanov <alexivanov@google.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org, pbonzini@redhat.com, 
 Alex Ivanov <alexivanov@google.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1348;
 envelope-from=3dZouawoKCsQkvo7s5kxy5qyyqvo.myw0ow4-no5ovxyxqx4.y1q@flex--alexivanov.bounces.google.com;
 helo=mail-dy1-x1348.google.com
X-Spam_score_int: -100
X-Spam_score: -10.1
X-Spam_bar: ----------
X-Spam_report: (-10.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.499,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 25 Dec 2026 11:57:38 -0500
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix wrapping of the primary TLB occupancy counter "n_used_entries".
When an entry is evicted, its removal from the primary TLB is already
accounted for. Invalidating that victim entry later incorrectly
decrements the counter a second time.

Under repeated address collisions, this causes an unsigned counter
underflow, making QEMU believe the TLB is heavily utilized and
triggering unnecessary exponential growth. On Cortex-M7, we observed the
TLB growing from 256 to 2,097,152 entries, increasing the memory cleared
per MPU-triggered flush from 8 KiB to 64 MiB.

This patch removes the redundant decrement while preserving the actual
invalidation, preventing pathological TLB growth without changing
guest-visible behavior.

A microbenchmark on the ARM MPS2 AN500 (Cortex-M7) shows a reduction in
median host CPU time from 1305.86 ms to 24.22 ms (53.9x speedup) when
instruction and MPU register accesses conflict in the primary TLB.

Fixes: 86e1eff8bc31 ("tcg: introduce dynamic TLB sizing")
AI-used-for: code
Signed-off-by: Alex Ivanov <alexivanov@google.com>
---
 accel/tcg/cputlb.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 8f5f834a87..10e846b673 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -460,9 +460,7 @@ static void tlb_flush_vtlb_page_mask_locked(CPUState *cpu, int mmu_idx,
 
     assert_cpu_is_self_or_stopped(cpu);
     for (k = 0; k < CPU_VTLB_SIZE; k++) {
-        if (tlb_flush_entry_mask_locked(&d->vtable[k], page, mask)) {
-            tlb_n_used_entries_dec(cpu, mmu_idx);
-        }
+        tlb_flush_entry_mask_locked(&d->vtable[k], page, mask);
     }
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


