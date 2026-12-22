Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE397606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cXfNJm+g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfg-0008N5-M9; Tue, 22 Dec 2026 06:04:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxex-0005Lb-8Q
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:04:02 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxev-0001yV-Ng
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:59 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso1592532eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937436; x=1798542236; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qrLGqKtfpEBxagMa8VozVy/Ssy8jg00jWxqY6VTYogU=;
 b=cXfNJm+g0d/f9Kz5+HAPUKWl0VUsigoVpQeIuQCM3xPClyeY/wX+W0+YBJCtVDKhYK
 FUGT/1baouUZYxKtw2KHAX4x//5q4zyj4XFY8lAdCOagMd/W5YZYHfGYOhjoJPwJNYRu
 F+Uiy2t7cAgxjH8DJSlGVawrffCzCYmbIlJg/d8psvzZcx/7G1TQSJDjS2mrQHRCgCp9
 T0Vy9Ts8G05fKxWEqa26Pqpn9yY9RdzGlw06jxw18qNQoIImNbdfyVtQ2OUT5pbrkZmq
 psZZgIaUl8yhM5DAyLJVJqIVk2FCphVwXnYeyDcR0cznKhvovAFkZFhQ/UdKAe66/Le3
 tyUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937436; x=1798542236;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qrLGqKtfpEBxagMa8VozVy/Ssy8jg00jWxqY6VTYogU=;
 b=cjL+yR3a0x1GcwPv2oCnYndX+75JluP6DPIORRyedrkV00gaB9OLlCRA38+akD2PU6
 PM8WzxpdKuq+7pAZakd3BxSVmkJDqsbqBt9W4OtW0+pOxzSgZlq9Z/jqJxCdBaXE02q6
 v670Dc3rqN2A8Pk64OjWfpM2cfCwolAXUTJGPSX4BzZpYpe1IeA/Mz4n6cxbvUJ8Rkbt
 nBJHmrRqld1NoL0lFOkXSFwU6846/z1yX9WJIgaSAKp8miEoE9jmnXHjBX2irtp8ecwF
 HKqeURrMcDrKBSajcRT+mmTog3kZgML6v/8HdlpoTo5KqFN93g2CQqfmUq9hvr3OF+5l
 ya4Q==
X-Gm-Message-State: AB4q+uGMLExl9x8hLLRIUT3PqYifzncMajh2E1l0mgwLwv2Bf2blOknA
 8thCnHwim7kv6H9jOK0fJ6dlyTDXLD9mQH/kywiHjkbg0C6DqPFF2t8uuUR74FW+E6mVGss9jcz
 Abox8A4o=
X-Gm-Gg: AZFdTZf76Fqd3F9R7TSuFixc5+JsyBjN0P69hZzB+ZdfYXpnwwj2QjhHBo+vCvVyhsm
 Axjb25p9+4R4qCNA+BKBaotMqqDZYgWN+Gk36X7lNAgT7XUZ2TdxMbrj7bAsfqm9dQuOs6Psw0p
 zco6NT16wkxNkN5w1tAXZ1GBmMJkT/wVBCr3okud8pF4vuD1zQD2u0GBrpvZocXh3IlaAA0zynh
 V6FfSIuyVH6RnLNHkl/QIsSkMY8szvCeOnA06wt+QpyB/ZLa2qojM/47wIZcG1peXfvllIudAoc
 /rZ+CIenqbLAaqLIimFfEFONMNOC29hw6mvCb1Jq8Z1cShVdjo6MNBOiV5NVzk2xqUTZxiG07c5
 jW74cpCfRzyO3DEpsm3EQrEgMB1VWFRp8tg8868C4tiHjzH+4qpeRV8meN5w0pzaKLOoWFotaqa
 3VzxYwt83FFr+GpIhQPhCPWUTUA4XCYlN33LwMXys/eHEdrXf3pCOAkbNlMXaztnQ7kJf3JE8SS
 pZ9056+GH48cVTjLz2A5AbiHCZDzG9iKkrL3caJfR8CCnNFQuwhKBTThITAt9nwt731LxtunMKc
 29eNpN9wmMIjSXtJh1A934ENQ9+S4CGgADgrj8KZQKMrg9SBnheTahc=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr2187673eec.26.1797937436122; 
 Tue, 22 Dec 2026 03:03:56 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:55 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 34/52] target/ppc: Simplify ppc_cpu_debug_check_watchpoint
Date: Tue, 22 Dec 2026 22:01:17 +1100
Message-ID: <20261222110135.3769238-35-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We don't need to check either ISA bit, because that's already
done starting with SPR registration.  Replace target_ulong with
uint64_t, as we're under TARGET_PPC64.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/ppc/tcg-excp_helper.c | 30 +++++++++---------------------
 1 file changed, 9 insertions(+), 21 deletions(-)

diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index b7cb813348..a2288bb625 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -354,35 +354,23 @@ bool ppc_cpu_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp)
 {
 #if defined(TARGET_PPC64)
     CPUPPCState *env = cpu_env(cs);
-    bool wt, wti, hv, sv, pr;
-    uint32_t dawrx;
+    uint32_t dawrx = env->spr[wp->id ? SPR_DAWRX1 : SPR_DAWRX0];
+    bool wt = extract32(dawrx, PPC_BIT_NR(59), 1);
+    bool wti = extract32(dawrx, PPC_BIT_NR(60), 1);
+    bool hv = extract32(dawrx, PPC_BIT_NR(61), 1);
+    bool sv = extract32(dawrx, PPC_BIT_NR(62), 1);
+    bool pr = extract32(dawrx, PPC_BIT_NR(62), 1);
 
-    if ((env->insns_flags2 & PPC2_ISA207) &&
-        (wp == env->dawr_watchpoint[0])) {
-        dawrx = env->spr[SPR_DAWRX0];
-    } else if ((env->insns_flags2 & PPC2_ISA310) &&
-               (wp == env->dawr_watchpoint[1])) {
-        dawrx = env->spr[SPR_DAWRX1];
-    } else {
+    if ((env->msr & (1ull << MSR_PR)) && !pr) {
         return false;
-    }
-
-    wt = extract32(dawrx, PPC_BIT_NR(59), 1);
-    wti = extract32(dawrx, PPC_BIT_NR(60), 1);
-    hv = extract32(dawrx, PPC_BIT_NR(61), 1);
-    sv = extract32(dawrx, PPC_BIT_NR(62), 1);
-    pr = extract32(dawrx, PPC_BIT_NR(62), 1);
-
-    if ((env->msr & ((target_ulong)1 << MSR_PR)) && !pr) {
-        return false;
-    } else if ((env->msr & ((target_ulong)1 << MSR_HV)) && !hv) {
+    } else if ((env->msr & (1ull << MSR_HV)) && !hv) {
         return false;
     } else if (!sv) {
         return false;
     }
 
     if (!wti) {
-        if (env->msr & ((target_ulong)1 << MSR_DR)) {
+        if (env->msr & (1ull << MSR_DR)) {
             return wt;
         } else {
             return !wt;
-- 
2.53.0


