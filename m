Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96CC606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nX+jbvR1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxdr-0002dz-5y; Tue, 22 Dec 2026 06:02:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdN-00028t-A9
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:27 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdB-0005Lf-31
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:14 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso1589223eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937319; x=1798542119; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7/IALFz4PSnn93eFoYbFT7gFhRW1v2orn3QGzIz8xq4=;
 b=nX+jbvR17wT/bCmUh+eDdft8Y0Jp1sDtIHMnRGIHkwJbmVBS6RffRB99xZdcsLixYs
 QPMIfkyHrBICtKBEG7ucH2/+HtURhztj16B7gR91901KqUtcet13461339L+zm/Cd3cV
 A/XCcCXnLYbqVsVfuWyY12Vlu63cwI1ewlIyJQpH59jVdlJOzNfv2omxJtTSbEMHDI7U
 6GhA/Nda/X2KTKBAnGp8AYGYFxKRCkk9VhywwZsTbItJLQkRaoPo9Taakv2cWOc0xG6b
 zMrRzZdVQ1NtNtZI2Q77ERRRDMTw+hLkEod6SX/7WoI9REAlysxpP6gOnydpMPEGoNsX
 V4cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937319; x=1798542119;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7/IALFz4PSnn93eFoYbFT7gFhRW1v2orn3QGzIz8xq4=;
 b=0zxmmip6gaN/RxYbz8lX4JDtoDTlzZPj3buS6uYUJ/PwHnLcd1g7/YfIJso/6lrxYD
 TC8qKT184KAr18uQbQXNGZfZwk5JmBM7gTXDHXFDrr/7qE0j5f9SWhtk5+csGX+G+gHQ
 767SOPC31F11Wr8zigQo+JbsJ/eOgyA3GAImxaubAu4S3z+JnLELWyEIPHxjmHf0/8to
 qQ/VPwiBMIn5L50QinrW2Yt557KoXXUBzRlX9trzp0DFMiBb3Ld+BNj2rPM0j+6EWoVl
 3VNTXOHbbBII3VRnQbAnvy3f3O95DBxyJqB3ZKaEPJeAQtgukw34RSbWj22JM+lRxrUA
 Z0XQ==
X-Gm-Message-State: AB4q+uEELWkMDITiUp7aQgn0IuYmFA+2uRtS5pWrwpeCLg9ZtWuQQ5Qo
 krO6Qojg07PPUGID/ebwMevI0LdxcotmyXKFy/GDfAYQDWMN0geDkHWgmoZcyMwXohAMoUNa9af
 jZ/EWqpU=
X-Gm-Gg: AZFdTZcb0UG0+Y/ErjGtR5PFxCR+gSizoelwdHP1LAYmcFrpFmiCnFfgNDkk6KhxHzb
 9JfGjKiCctbGOs4pqcTefjTIOB+FawqVRh//VFYyUC5lfDrblbiXtc+m/Ic2pHNcLaX50vSumDY
 NM3ZAdqT5IjFXW44sNTvaD9ETPXbtZDdfHFMk2DgE57x7WpeMEV0PtD835dAXsktNSYyjpqJDFs
 Mn78Z4qrM88jz8W/SLfAisyK4CJm4Jp6H9bbsjTZEAzX55gB1Vk19ozcF93AKcSk6unn+VsYgKI
 iqV2mYmeYIEdMPCLnPLJaP+3RgxMAdVUy+jezxiyRJXgl7egTt6SOgwroo4v47c28fql6Uy12jj
 3yTuVlFyxHx29hiPD5wgIovB0mW5alXpU9oAqxDnguYnHHL+Fn6h9d9C5GfQjgYDhCSc/pvUUlr
 QnkXWb+NXUaoZFjdTOtpqWVcJM2UGSvclhfqPEXWdi3ZvG2Dt7QP27kQgJ+AMm2K3k1XM5zRf+H
 Km3d5/jp/t7BtG4Rn1nLsLn5AXBlUvW1WLY1+64WKeocxrunTRmNUBxfVxE8A/6toZCcp9eZ4Q5
 vtnqzzVN1wdKruL2SvsespLNnBcukLSXsUCLTrL5W1azQfQEW7fPkzo=
X-Received: by 2002:a05:7300:8196:b0:38a:5525:9f9b with SMTP id
 5a478bee46e88-38b278cf02cmr2281396eec.20.1797937318568; 
 Tue, 22 Dec 2026 03:01:58 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.01.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:01:58 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 04/52] qemu/typedefs: Declare CPUBreakpoint and
 CPUWatchpoint globally
Date: Tue, 22 Dec 2026 22:00:47 +1100
Message-ID: <20261222110135.3769238-5-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Adjust all uses of 'struct' in the uses of this type.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/breakpoint.h | 8 ++++----
 include/hw/core/cpu.h     | 2 --
 include/qemu/typedefs.h   | 2 ++
 target/arm/cpu.h          | 4 ++--
 target/i386/cpu.h         | 4 ++--
 target/ppc/cpu.h          | 4 ++--
 target/riscv/cpu.h        | 4 ++--
 target/xtensa/cpu.h       | 4 ++--
 target/riscv/tcg/debug.c  | 4 ++--
 9 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/include/exec/breakpoint.h b/include/exec/breakpoint.h
index c886f3afb7..f1186b909f 100644
--- a/include/exec/breakpoint.h
+++ b/include/exec/breakpoint.h
@@ -28,20 +28,20 @@ typedef uint32_t BreakpointFlags;
 #define BP_WATCHPOINT_HIT_WRITE (BP_MEM_WRITE << BP_HIT_SHIFT)
 #define BP_WATCHPOINT_HIT       (BP_MEM_ACCESS << BP_HIT_SHIFT)
 
-typedef struct CPUBreakpoint {
+struct CPUBreakpoint {
     vaddr pc;
     BreakpointFlags flags;
     QTAILQ_ENTRY(CPUBreakpoint) entry;
-} CPUBreakpoint;
+};
 
-typedef struct CPUWatchpoint {
+struct CPUWatchpoint {
     vaddr vaddr;
     vaddr len;
     vaddr hitaddr;
     MemTxAttrs hitattrs;
     int flags; /* BP_* */
     QTAILQ_ENTRY(CPUWatchpoint) entry;
-} CPUWatchpoint;
+};
 
 int cpu_breakpoint_insert(CPUState *cpu, vaddr pc, BreakpointFlags flags,
                           CPUBreakpoint **breakpoint);
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 0380a20b5c..dd0648d67b 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -84,8 +84,6 @@ DECLARE_CLASS_CHECKERS(CPUClass, CPU,
     typedef struct ArchCPU CpuInstanceType; \
     OBJECT_DECLARE_TYPE(ArchCPU, CpuClassType, CPU_MODULE_OBJ_NAME);
 
-typedef struct CPUWatchpoint CPUWatchpoint;
-
 /* see physmem.c */
 struct CPUAddressSpace;
 
diff --git a/include/qemu/typedefs.h b/include/qemu/typedefs.h
index 4843e276ab..8396f1ca37 100644
--- a/include/qemu/typedefs.h
+++ b/include/qemu/typedefs.h
@@ -40,9 +40,11 @@ typedef struct Chardev Chardev;
 typedef struct Clock Clock;
 typedef struct ConfidentialGuestSupport ConfidentialGuestSupport;
 typedef struct CPUArchState CPUArchState;
+typedef struct CPUBreakpoint CPUBreakpoint;
 typedef struct CPUPluginState CPUPluginState;
 typedef struct CPUState CPUState;
 typedef struct CPUTLBEntryFull CPUTLBEntryFull;
+typedef struct CPUWatchpoint CPUWatchpoint;
 typedef struct DeviceState DeviceState;
 typedef struct DirtyBitmapSnapshot DirtyBitmapSnapshot;
 typedef struct DisasContextBase DisasContextBase;
diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index b2f393f501..bbeb9ec58a 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -756,8 +756,8 @@ typedef struct CPUArchState {
         ARMVectorReg za[ARM_MAX_VQ * 16];
     } za_state;
 
-    struct CPUBreakpoint *cpu_breakpoint[16];
-    struct CPUWatchpoint *cpu_watchpoint[16];
+    CPUBreakpoint *cpu_breakpoint[16];
+    CPUWatchpoint *cpu_watchpoint[16];
 
     /* Optional fault info across tlb lookup. */
     ARMMMUFaultInfo *tlb_fi;
diff --git a/target/i386/cpu.h b/target/i386/cpu.h
index 3945e90371..6e2aaa64e0 100644
--- a/target/i386/cpu.h
+++ b/target/i386/cpu.h
@@ -2211,8 +2211,8 @@ typedef struct CPUArchState {
     target_ulong exception_next_eip;
     target_ulong dr[8]; /* debug registers; note dr4 and dr5 are unused */
     union {
-        struct CPUBreakpoint *cpu_breakpoint[4];
-        struct CPUWatchpoint *cpu_watchpoint[4];
+        CPUBreakpoint *cpu_breakpoint[4];
+        CPUWatchpoint *cpu_watchpoint[4];
     }; /* break/watchpoints for dr[0..3] */
     int old_exception;  /* exception in flight */
 
diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 0f44096bad..39247d1a15 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1322,8 +1322,8 @@ struct CPUArchState {
     /* MMU context, only relevant for full system emulation */
 #if defined(TARGET_PPC64)
     ppc_slb_t slb[MAX_SLB_ENTRIES]; /* PowerPC 64 SLB area */
-    struct CPUBreakpoint *ciabr_breakpoint;
-    struct CPUWatchpoint *dawr_watchpoint[2];
+    CPUBreakpoint *ciabr_breakpoint;
+    CPUWatchpoint *dawr_watchpoint[2];
 #endif
     target_ulong sr[32];   /* segment registers */
     uint32_t nb_BATs;      /* number of BATs */
diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index 49a1186bdb..c2295fabed 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -491,8 +491,8 @@ struct CPUArchState {
     uint64_t *tdata1;
     uint64_t *tdata2;
     uint64_t *tdata3;
-    struct CPUBreakpoint **cpu_breakpoint;
-    struct CPUWatchpoint **cpu_watchpoint;
+    CPUBreakpoint **cpu_breakpoint;
+    CPUWatchpoint **cpu_watchpoint;
     QEMUTimer **itrigger_timer;
     int64_t last_icount;
     bool itrigger_enabled;
diff --git a/target/xtensa/cpu.h b/target/xtensa/cpu.h
index 3440c27862..8e7f338529 100644
--- a/target/xtensa/cpu.h
+++ b/target/xtensa/cpu.h
@@ -547,9 +547,9 @@ struct CPUArchState {
     unsigned static_vectors;
 
     /* Watchpoints for DBREAK registers */
-    struct CPUWatchpoint *cpu_watchpoint[MAX_NDBREAK];
+    CPUWatchpoint *cpu_watchpoint[MAX_NDBREAK];
     /* Breakpoints for IBREAK registers */
-    struct CPUBreakpoint *cpu_breakpoint[MAX_NIBREAK];
+    CPUBreakpoint *cpu_breakpoint[MAX_NIBREAK];
 };
 
 /**
diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index d2ba73252b..6a7ddbe440 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1159,8 +1159,8 @@ void riscv_trigger_realize(CPURISCVState *env)
     env->tdata1 = g_new0(uint64_t, env->num_triggers);
     env->tdata2 = g_new0(uint64_t, env->num_triggers);
     env->tdata3 = g_new0(uint64_t, env->num_triggers);
-    env->cpu_breakpoint = g_new0(struct CPUBreakpoint *, env->num_triggers);
-    env->cpu_watchpoint = g_new0(struct CPUWatchpoint *, env->num_triggers);
+    env->cpu_breakpoint = g_new0(CPUBreakpoint *, env->num_triggers);
+    env->cpu_watchpoint = g_new0(CPUWatchpoint *, env->num_triggers);
     env->itrigger_timer = g_new0(QEMUTimer *, env->num_triggers);
 
     for (i = 0; i < env->num_triggers; i++) {
-- 
2.53.0


