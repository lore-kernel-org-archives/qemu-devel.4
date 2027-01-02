Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCB7606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XU25LD0s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvV7-0003gR-RC; Sat, 02 Jan 2027 04:34:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvV5-0003XU-TB
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:11 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvV4-0007ph-33
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:11 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1d6231bbce7so1187335c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882449; x=1799487249;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iv3HHLBvBY4dtsUWaktLw7Af4EzSVhMx7UpM06HqtpM=;
 b=XU25LD0sQkMXqRf/nmcrvU+mgTSIGiayl+pzE8EqZTKtG/Emh1tVqGYQlALJE2jSDC
 o8ftFKAFHJ/c5HSGBns71+MdpAlLTRCSI5WYvwU1ax8XRBYlrL7c8o1g62xz9KqgQiv8
 aw8L/xPoLBUN7nBKlfOHrUTQh/zff2BRUXqwDyaxiKqih2hWyk2e9xN1ztzUXAYFh0F3
 yd5PF6tnzDWVBSkMp0ufVMBYxizTKtc6aVwE7riCJttO8dZSHIM4Ae4ToymkbBXLEIa0
 Gkmc8Dl8PX8utnwnlJjWsoY8ZGzSmE4P/jTCYwzBKOWG3CAvQgwwRUFU+0aFwpJiPALG
 GHJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882449; x=1799487249;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iv3HHLBvBY4dtsUWaktLw7Af4EzSVhMx7UpM06HqtpM=;
 b=o7RY81tDOE8QCk9XizgKhygxGGX9a2W//NPCO8UJkDfVRnODJ3jj1U5vpe/0o2bba8
 i+v6MmRL8XOcmZHymp/SQ0nGmuSkjCf4EmEe8u/XcOmT0edSqjZ61voRNayjoMkW7MjK
 D8VtckpIseamSaEh/v4XNeKrU0+VP5xOlELl3p41Z2y76zssC6nXoRd1ZRfPR6io0z3A
 nU16Uf8h2crD6W52jtv++re/yXbn5JzhdQjaK2tkmVyAGC86ZxQozw1qmSCnp6LAMFXq
 aElMXzFG1ZTPzOT3h1YSMxc06vrAwzk9OcJ2vjLwZ30aCwa/lepi1pCqhEF0ew0BjeT3
 3VgA==
X-Gm-Message-State: AB4q+uEWFif8wLE5cW6v8WfYE9hkXwfOWBUXWQ1TVIdyjn3tsY9d1afu
 8v3eFsxID/hR4B1o6t781i4Eay/GpF22r3myfB3RCEjTvlfzvz3NxyId7XxdwaXkAzg0PJwLLKf
 VAFfem0o=
X-Gm-Gg: AZFdTZet73OpaMFI6ti/e3YpVDNIG8bpxG93W2Z8Q4bo1R8i+di+erMeU686R6bUnzL
 7fEODbmZkBx8KIBiBytCkpLt1+Pjt9e/Caw9rHmeLYUAYGZHvU8lywuGyDggWXIlRy7V0yj3Po0
 cto2lPfOkMRjbOSkSXgxkFhH0SAQHdhwd7+b77evqy6SQmw6VPD3Etw8G3ib7t/nJ9VNs9O5Cvh
 /nyJ2WGQUwKB/VDyYWvbaskijFtBUgkz13craEmKuHKbzZm7qBEnTPIHdojH3/H2s77Su7kppFP
 lWUeUlx2zxj6rDONQyvZbKSPuQKYgEYO5CU2E8WtlVIhMlXtPthoEaKoJnuYOFxF7sW4gcqtM6K
 D0V4lonXEZ6jJpepZKySuUHhVrvUZ8Znbel0U2rDb7LYCgCZdvKQLg0bjdJoFOzwU/L/gv3t7nI
 q+WHSSlLGnU3Y/qTGcS1XC6ZLBT4v/u2KPvBBhdK82jqY7JsEaP2WY96oW/NIggBrTpmmA71RDN
 5Q0yeJhGUDoGm+ENLtw+bjVB1EkeQyhR0jxspJYAi+z+jekWvyADKmXfZ5/49M3NMWxlIXJwphx
 8OABmPOgDmQJDpKPYgkhFjiaOhH7MjLwKq646hbqNTZ8sZZVoPJm0MPO2WVH93tGNWw+95CXMQ2
 e
X-Received: by 2002:a05:7023:c9c6:10b0:1c3:bf29:9e2f with SMTP id
 a92af1059eb24-1c9b373834dmr36781547c88.3.1798882448484; 
 Sat, 02 Jan 2027 01:34:08 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:08 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 29/88] accel/tcg: Simplify tlb_mmu_resize_locked
Date: Sat,  2 Jan 2027 20:32:00 +1100
Message-ID: <20270102093259.2313570-30-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122f;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x122f.google.com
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

Now that we're not trying to resize both table and fulltlb
simultaneously, the conditional memory management is easier.
Use g_try_renew, and if that fails, leave things alone.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 29 ++++++-----------------------
 1 file changed, 6 insertions(+), 23 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 28208a84b3..5e5b4ec876 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -191,6 +191,7 @@ static void tlb_mmu_resize_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast,
     int64_t window_len_ms = 100;
     int64_t window_len_ns = window_len_ms * 1000 * 1000;
     bool window_expired = now > desc->window_begin_ns + window_len_ns;
+    CPUTLBEntry *new_table;
 
     if (desc->n_used_entries > desc->window_max_entries) {
         desc->window_max_entries = desc->n_used_entries;
@@ -226,30 +227,12 @@ static void tlb_mmu_resize_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast,
         return;
     }
 
-    g_free(fast->table);
-
-    tlb_window_reset(desc, now, 0);
-    /* desc->n_used_entries is cleared by the caller */
-    fast->mask = (new_size - 1) << CPU_TLB_ENTRY_BITS;
-    fast->table = g_try_new(CPUTLBEntry, new_size);
-
-    /*
-     * If the allocation fails, try smaller sizes. We just freed some
-     * memory, so going back to half of new_size has a good chance of working.
-     * Increased memory pressure elsewhere in the system might cause the
-     * allocations to fail though, so we progressively reduce the allocation
-     * size, aborting if we cannot even allocate the smallest TLB we support.
-     */
-    while (fast->table == NULL) {
-        if (new_size == (1 << CPU_TLB_DYN_MIN_BITS)) {
-            error_report("%s: %s", __func__, strerror(errno));
-            abort();
-        }
-        new_size = MAX(new_size >> 1, 1 << CPU_TLB_DYN_MIN_BITS);
+    new_table = g_try_renew(CPUTLBEntry, fast->table, new_size);
+    if (new_table) {
+        /* desc->n_used_entries is cleared by the caller */
         fast->mask = (new_size - 1) << CPU_TLB_ENTRY_BITS;
-
-        g_free(fast->table);
-        fast->table = g_try_new(CPUTLBEntry, new_size);
+        fast->table = new_table;
+        tlb_window_reset(desc, now, 0);
     }
 }
 
-- 
2.53.0


