Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1967606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CLJcGDDq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxcy-0001yD-1K; Tue, 22 Dec 2026 06:01:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxcw-0001xQ-IV
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:01:54 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxcu-0004kS-F3
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:01:53 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38431138772so832856eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937311; x=1798542111; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XGBbgIKK06tcwSx6dV6id78cLbP8Qschc6n8IPJwWqU=;
 b=CLJcGDDq5zOPgk7n/ic2sZqup+rNpLj1B3gOE39984xAV2lyW8FHYmqtMUMVV5I7JA
 2tGRGWPnTyHjGM1OS0fxefhmr5jvXMcchxHNo2WfeFEZc303kaqNZORbr2u362cZfddU
 GniqjoG3sxYUnS4e2LEa0BdKBt+d1B/yakTE749agXPNUtxHnGL5MtvZCnbXMygaRIGa
 v6z+IgnWZwBH0TO1dK4MOzO+/MCJ4a6WGUYeI8cmWfCJdIdiKR+t61ec3KogXa+4YBCE
 axptfv4SXz3jTM9elSOTIzsNcOwvGd/WxWr81naGPo2lskgj1Rbw2HADV0Bl2jsGoyo3
 PchA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937311; x=1798542111;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XGBbgIKK06tcwSx6dV6id78cLbP8Qschc6n8IPJwWqU=;
 b=ukcXOEmbzaqQSPAyACx40Hxnvm0RWZ1TsFZ2w6GmshubzFaTm7Ep6UKrOVPvlhVbOL
 2GWYH3bw0P40MVSkl3JbLCxRhZ1L5CYLQUdS4Y/j0y/tRHYsyJU9memxmZpi9xsmOzSY
 qgO5MJviLmkt5hKIbxAqFpknD4wCj4+sH3cOjq704NkOf0E3VvX5EG2IpDF1EqA4X7rU
 76irme9qDHzdpOFt8GeIAKpYQCblxDi0V/Q8/eFqjWD/wKrYAeiT54YKwsPPcSyimpRD
 rp4PosdqOcsGX6JXos5AlvPP2hdgTHRchsxZ9uEl9uHtyiY+bXoSrNpcE+UvMSyMHsPD
 xeYQ==
X-Gm-Message-State: AB4q+uHgYRIK0Dt7V4OYzL28iEAV32PMeN/ITf03kRHzBtg9VRWFabA8
 FjP/i4Vu1XQknd2KDywLhHkTqtsFXnxBWr0LD/vXmvdoPUufNR4KkxoaGoaUzxDubAUjS8cQwzE
 H35mRpcs=
X-Gm-Gg: AZFdTZdpocX1fDeTgHCLeqUIIBFSy83XUZCi0B9SxcWPjXfACBP0YBp96gnCwmduign
 Aq66ZRLy2Jwk0WfW+LmPcIOFmJW6bBB3SnWILzpgxEkO1gbCu+J70yXelMQ//6qnmQ755TdbS4f
 eycRBffNOnjz+PKehbB60rN+dAC9/D9NH+gaYwmDwZZpmJ8ZfpnHdjWH+52DN4y8qjbX/JVGaYA
 tX2Jyb41BTSh8o+mJpzpPGCLv6zscBc26c7+Slg8eN/s4pzNz+JhmwqxeFSSKhLMJKpEOtHvulI
 zV6Nu0+GcwHAmsryqgLKWsNaTtESSI1AD7IluCfaoXzlhih7NBzZrD02skmsoU89+HVVy1NX2GY
 5FYQtRPteCo73J08xoTcq6lNLoPPWfBklNlQXY+6u+r5MgtpqiWmrCoY+cOons3W0r3jKiZL4qs
 yI34w4WPg/5rZIlggG51Voa63Pu0Te4x2klRP9Pq9/QmGPLxPiwKCoNBHP9q9HzkjoMjO4Iu5Ke
 3Ayg0UxKX1puwdfYh1LL+WeQCZofyRwPh4zNPeVcL+F0VZZ+wotr2xnb3Vh6MFgb2M8ZQoGgBaI
 bvCSX7YK8ZRHo5P/qcLO8REQJKjGLdTF6CejNKRaQp129M+yFW2CBZA=
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id
 5a478bee46e88-38b181e7639mr2249550eec.4.1797937310769; 
 Tue, 22 Dec 2026 03:01:50 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:01:50 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 02/52] exec/breakpoint: Move BP declarations from
 hw/core/cpu.h
Date: Tue, 22 Dec 2026 22:00:45 +1100
Message-ID: <20261222110135.3769238-3-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move cpu_breakpoint_* declarations to exec/breakpoint.h.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/breakpoint.h | 7 +++++++
 include/hw/core/cpu.h     | 7 -------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/exec/breakpoint.h b/include/exec/breakpoint.h
index df772dfc70..e6aa630d17 100644
--- a/include/exec/breakpoint.h
+++ b/include/exec/breakpoint.h
@@ -43,4 +43,11 @@ typedef struct CPUWatchpoint {
     QTAILQ_ENTRY(CPUWatchpoint) entry;
 } CPUWatchpoint;
 
+int cpu_breakpoint_insert(CPUState *cpu, vaddr pc, BreakpointFlags flags,
+                          CPUBreakpoint **breakpoint);
+int cpu_breakpoint_remove(CPUState *cpu, vaddr pc, BreakpointFlags flags);
+void cpu_breakpoint_remove_by_ref(CPUState *cpu, CPUBreakpoint *breakpoint);
+void cpu_breakpoint_remove_all(CPUState *cpu, BreakpointFlags mask);
+bool cpu_breakpoint_test(CPUState *cpu, vaddr pc, BreakpointFlags mask);
+
 #endif
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index f01cb89c80..0380a20b5c 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -1190,13 +1190,6 @@ static inline bool cpu_single_stepping(const CPUState *cpu)
     return cpu->singlestep_flags & SSTEP_ENABLE;
 }
 
-int cpu_breakpoint_insert(CPUState *cpu, vaddr pc, BreakpointFlags flags,
-                          CPUBreakpoint **breakpoint);
-int cpu_breakpoint_remove(CPUState *cpu, vaddr pc, BreakpointFlags flags);
-void cpu_breakpoint_remove_by_ref(CPUState *cpu, CPUBreakpoint *breakpoint);
-void cpu_breakpoint_remove_all(CPUState *cpu, BreakpointFlags mask);
-bool cpu_breakpoint_test(CPUState *cpu, vaddr pc, BreakpointFlags mask);
-
 /**
  * cpu_get_address_space:
  * @cpu: CPU to get address space from
-- 
2.53.0


