Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE788606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K7gGutra
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxe7-0003WI-UP; Tue, 22 Dec 2026 06:03:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxe0-00034b-Bb
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:00 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdv-0000yh-Mk
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:59 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso1590865eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937374; x=1798542174; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nyVgjvol3tiVwFvxfwOi6978RJ3mx+6hAFQXDSxWZKk=;
 b=K7gGutrajyoO5y9fQYueTVv0prTE3+CtICb1KLj/dFAqw4xWimFaEB5wO58R2Dfer8
 b9xEPWO0Py+NIYSZcPqSNN4fZ0ymOaIIcrtshjrq8u6vIGAsaALZOyP6kTSCqLJ4wp8S
 SdJQhNESbz+Lej1NsLNdHYbXfJvudGRY89lmid03yeTJP6+dm8wziecGvEFsgLgJdHgr
 oTyJh3+i2IFDtMKSWBWf0ZzB4jwp/f3VfZzJXyuL0+MGyxwgZ7K3yTXlM9xHY68zbgmE
 33RByPsyhe0cnFscMxSpKSvVD41L6+5BOL9DHvWslR6VgC2Ap0LgayLKcyPxov2FNylj
 B2TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937374; x=1798542174;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nyVgjvol3tiVwFvxfwOi6978RJ3mx+6hAFQXDSxWZKk=;
 b=l2jiFw7g8KuqGBQaMFJ7RFVjQ46IUH/FPOr7D1WZuh7Kc+NgkLcvt2Z6F/T9oZcGvK
 1BwDY+zi9WrDF1nlxB8El86hC8RLL0Jfa/kaDkR8s62DNBakGEUWgBoCJqmcXjBLpQ4U
 Y0uwhOj67DX8XZE3dUJ4oLf2hy80kR2kX4uU4IcSLSfsjwDJfXKUFZ3Q2FqqEe2fF5vw
 8/2220QYkzJ+VQtMexEuZMZ9v5g+y6iKm4DgIG4ff2HIm3vS6G0qUobnEwuydzGcyTsX
 I30o5yJDzuXdnVWrCpjyjov79Hwu/nZ9ZcIeNXFcKENamh8a5VNQ/oPOdEtw5Enf5Dbq
 /dBw==
X-Gm-Message-State: AB4q+uFSeEEjRvEdHNAWI6Ll86L6dRlplPRqLjhfOuJreg3lsNIC0xYK
 A6rRvpOPgnDhJDmujcZ+Ufw5sxgHN87FRtD5CDDVL7EpySMT/+aXbnzpVxCvbw0McDuQ7Jf0jky
 MAhkXxDk=
X-Gm-Gg: AZFdTZfFyRr7GH2rYQs0my0S2AnQ76Y+CzHgK2Rdbl8pvohX+jbkia5MomgV3gLk+8I
 YRmkPsnXE3d/QbKYVKLE2dMo/bvI7F1jFhTgTCVHM8R52FoecSWhpMcA3d1hgAOuolK5OPErADi
 tRHwuF/LDac0jrmOT1py7RySE8i8LnoJKJ63chdYIdyev/P/wAD83u205ysMmzGcuXfKbwH22xB
 YHzmbifH07kdHZDSTpxJAMp74WrddhuQesr5Qm5Ua1jNIE75hhYYCsYnRdy3EqTYp2j78VwE7UH
 0+BGlca+SVvc8hkt7avRB2NQIgFVkGELiQEuS29c+4Ga1DEh4qGyBt1pMXiS/T/Q+PooPm5FRTa
 YNZ7xA4xofJ6EGpP+NJfJAFzEF44nsBmtZO0KB6+TQfvEhF2Z6raBdhrE8ZRQnuQKINIE0P9WAg
 IKWFGywpHKdPBYMvEZABxuSqxmYfHsuOYfT+f5oXuTeK7BADz123+IgktFYMDXGV6RL2Fr4g/co
 A3s1zAkOi9/kGey6FmtfsIPgnOZ8zszY4h7APY5deknWoXrQ2J0J/hN04N7uNk+zNoWt42rpnAx
 KfR46HkhU/0sZD+W0LZJeYGusSE8PXihbUCJm5vNzbOP6FFfxfj1m14=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr2183674eec.26.1797937373983; 
 Tue, 22 Dec 2026 03:02:53 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:53 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 18/52] gdbstub: Report actual watchpoint trigger address
Date: Tue, 22 Dec 2026 22:01:01 +1100
Message-ID: <20261222110135.3769238-19-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1336.google.com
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

While gdb doesn't care either way, it seems more correct to
report the address of the watchpoint hit, rather than the
beginning of the watchpoint region.

Adjust all virtualization hosts which construct a dummy
CPUWatchpoint structure.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 gdbstub/system.c       | 4 ++--
 target/arm/hvf/hvf.c   | 1 +
 target/arm/kvm.c       | 1 +
 target/i386/kvm/kvm.c  | 4 ++--
 target/ppc/kvm.c       | 4 ++--
 target/s390x/kvm/kvm.c | 2 +-
 6 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/gdbstub/system.c b/gdbstub/system.c
index 15484dee0b..d122fc4450 100644
--- a/gdbstub/system.c
+++ b/gdbstub/system.c
@@ -166,10 +166,10 @@ static void gdb_vm_state_change(void *opaque, bool running, RunState state)
             }
             trace_gdbstub_hit_watchpoint(type,
                                          gdb_get_cpu_index(cpu),
-                                         cpu->watchpoint_hit->vaddr);
+                                         cpu->watchpoint_hit->hitaddr);
             g_string_printf(buf, "T%02xthread:%s;%swatch:%" VADDR_PRIx ";",
                             GDB_SIGNAL_TRAP, tid->str, type,
-                            cpu->watchpoint_hit->vaddr);
+                            cpu->watchpoint_hit->hitaddr);
             cpu->watchpoint_hit = NULL;
             goto send_packet;
         } else {
diff --git a/target/arm/hvf/hvf.c b/target/arm/hvf/hvf.c
index 4334ff866d..1827fd904d 100644
--- a/target/arm/hvf/hvf.c
+++ b/target/arm/hvf/hvf.c
@@ -2397,6 +2397,7 @@ static int hvf_handle_exception(CPUState *cpu, hv_vcpu_exit_exception_t *excp)
         if (!wp) {
             error_report("EXCP_DEBUG but unknown hw watchpoint");
         }
+        wp->hitaddr = excp->virtual_address;
         cpu->watchpoint_hit = wp;
         break;
     }
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index df86ad387c..97bb413fdc 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1587,6 +1587,7 @@ static bool kvm_arm_handle_debug(ARMCPU *cpu,
     {
         CPUWatchpoint *wp = find_hw_watchpoint(cs, debug_exit->far);
         if (wp) {
+            wp->hitaddr = debug_exit->far;
             cs->watchpoint_hit = wp;
             return true;
         }
diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 4963e83e41..6953d76371 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -6288,13 +6288,13 @@ static int kvm_handle_debug(X86CPU *cpu,
                     case 0x1:
                         ret = EXCP_DEBUG;
                         cs->watchpoint_hit = &hw_watchpoint;
-                        hw_watchpoint.vaddr = hw_breakpoint[n].addr;
+                        hw_watchpoint.hitaddr = hw_breakpoint[n].addr;
                         hw_watchpoint.flags = BP_MEM_WRITE;
                         break;
                     case 0x3:
                         ret = EXCP_DEBUG;
                         cs->watchpoint_hit = &hw_watchpoint;
-                        hw_watchpoint.vaddr = hw_breakpoint[n].addr;
+                        hw_watchpoint.hitaddr = hw_breakpoint[n].addr;
                         hw_watchpoint.flags = BP_MEM_ACCESS;
                         break;
                     }
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index d30c91ac2d..27484e468d 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -1593,11 +1593,11 @@ static int kvm_handle_hw_breakpoint(CPUState *cs,
                                         KVMPPC_DEBUG_WATCH_WRITE)) {
             BreakpointFlags flag = 0;
 
-            n = find_hw_watchpoint(arch_info->address,  &flag);
+            n = find_hw_watchpoint(arch_info->address, &flag);
             if (n >= 0) {
                 handle = DEBUG_RETURN_GDB;
                 cs->watchpoint_hit = &hw_watchpoint;
-                hw_watchpoint.vaddr = hw_debug_points[n].addr;
+                hw_watchpoint.hitaddr = arch_info->address;
                 hw_watchpoint.flags = flag;
             }
         }
diff --git a/target/s390x/kvm/kvm.c b/target/s390x/kvm/kvm.c
index f2917b9007..f3bde7d206 100644
--- a/target/s390x/kvm/kvm.c
+++ b/target/s390x/kvm/kvm.c
@@ -1890,7 +1890,7 @@ static int kvm_arch_handle_debug_exit(S390CPU *cpu)
     case KVM_HW_WP_WRITE:
         if (find_hw_breakpoint(arch_info->addr, -1, arch_info->type)) {
             cs->watchpoint_hit = &hw_watchpoint;
-            hw_watchpoint.vaddr = arch_info->addr;
+            hw_watchpoint.hitaddr = arch_info->addr;
             hw_watchpoint.flags = BP_MEM_WRITE;
             ret = EXCP_DEBUG;
         }
-- 
2.53.0


