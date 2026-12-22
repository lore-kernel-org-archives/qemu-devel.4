Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E8E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b=iA3DEuMD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg09R-0002pu-Ui; Tue, 22 Dec 2026 08:43:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <muliang.shou@sjtu.edu.cn>)
 id 1xfvWI-0003VH-B8
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:46:54 -0500
Received: from smtp186.sjtu.edu.cn ([202.120.2.186])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <muliang.shou@sjtu.edu.cn>)
 id 1xfvWF-0004lV-Qk
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:46:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sjtu.edu.cn;
 s=default; t=1797929165;
 bh=N1JG5jexmOVaZQKzoQjuifihU6jjLkwH7mviiCpG5zk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=iA3DEuMDUVe8M+0JRjpszIxPJTP8P9QKd5rlcTTHo34WHTtVMsDjnlNB1fo8eDHkn
 7QXy3OUQQxbwXVRH5ULV2HpuEcbWJHZcp+EfJRLjhpcljNc8X8rzPBOTzFtxTWPNDz
 //4ilde05TGeLlCE8edcUi4+GXUOQs/HUK8eMoaDDLB725a7uMBNYS8sBTHq1dnmro
 VGzFuceJ9JW9gO6+w710IQLjGS/ewffDUSJu4GlyoJV1PouhdF/6VJHqew+5zpBaiZ
 RRQ/WtucBKa3cBi9Jcac09He/pci7YrqKpmsMiM1+gOO9Ipl2I32Gdj4aE30ZBiUVN
 nTUHRXwrpmG5g==
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp186.sjtu.edu.cn (Postfix) with ESMTPS id D5F202FF5C6;
 Tue, 22 Dec 2026 08:46:05 +0000 (UTC)
Received: from mshou-H610M-K-DDR4.. (unknown [202.120.40.100])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id C6E01143654;
 Tue, 22 Dec 2026 16:46:04 +0800 (CST)
From: Muliang Shou <muliang.shou@sjtu.edu.cn>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, pbonzini@redhat.com, mtosatti@redhat.com,
 richard.henderson@linaro.org, mst@redhat.com, david@kernel.org,
 imammedo@redhat.com, cohuck@redhat.com, philmd@oss.qualcomm.com,
 zhao1.liu@intel.com, marcandre.lureau@redhat.com, berrange@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 liulingling@sjtu.edu.cn
Subject: [RFC PATCH 2/4] kvm: support partitioned vCPU execution for GVM
Date: Tue, 22 Dec 2026 16:45:56 +0800
Message-ID: <20261222084558.1329887-3-muliang.shou@sjtu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222084558.1329887-1-muliang.shou@sjtu.edu.cn>
References: <20261222084558.1329887-1-muliang.shou@sjtu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=202.120.2.186;
 envelope-from=muliang.shou@sjtu.edu.cn; helo=smtp186.sjtu.edu.cn
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:43:26 -0500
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

Restrict guest execution to locally assigned vCPUs and retain
remote vCPUs as placeholders to preserve the guest CPU topology.

Provide synchronization for remote vCPU threads during CPU pause
and removal without requiring them to enter KVM_RUN.

Signed-off-by: Muliang Shou <muliang.shou@sjtu.edu.cn>
---
 accel/kvm/kvm-accel-ops.c | 11 ++++++
 include/system/gvm.h      | 14 +++++++
 system/cpus.c             | 30 +++++++++++++++
 system/gvm.c              | 78 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 133 insertions(+)

diff --git a/accel/kvm/kvm-accel-ops.c b/accel/kvm/kvm-accel-ops.c
index 47244d33f7..52ebf8ab8e 100644
--- a/accel/kvm/kvm-accel-ops.c
+++ b/accel/kvm/kvm-accel-ops.c
@@ -27,6 +27,9 @@
 
 #include <linux/kvm.h>
 #include "kvm-cpus.h"
+#ifdef CONFIG_GVM
+#include "system/gvm.h"
+#endif
 
 static void *kvm_vcpu_thread_fn(void *arg)
 {
@@ -48,6 +51,14 @@ static void *kvm_vcpu_thread_fn(void *arg)
     qemu_guest_random_seed_thread_part2(cpu->random_seed);
 
     do {
+#ifdef CONFIG_GVM
+        if (!gvm_cpu_is_local(cpu->cpu_index)) {
+            bql_unlock();
+            gvm_wait_for_unplug(cpu);
+            bql_lock();
+            break;
+        }
+#endif
         qemu_process_cpu_events(cpu);
 
         if (cpu_can_run(cpu)) {
diff --git a/include/system/gvm.h b/include/system/gvm.h
index b55292851c..a58c63296a 100644
--- a/include/system/gvm.h
+++ b/include/system/gvm.h
@@ -11,9 +11,23 @@
 void gvm_parse_local_cpu(const char *arg);
 void gvm_set_shm_path(const char *path);
 void gvm_configure(MachineState *ms, bool incoming, bool preconfig_requested);
+void gvm_init_remote_cpus(void);
+void gvm_notify_unplug(void);
+void gvm_wait_for_unplug(CPUState *cpu);
+void gvm_wake_remote_cpus(void);
 
 static inline bool gvm_enabled(void)
 {
     return current_machine && current_machine->gvm_enabled;
 }
+
+static inline bool gvm_cpu_is_local(int index)
+{
+    MachineState *ms = current_machine;
+
+    return !gvm_enabled() ||
+           (index >= ms->local_cpu_start_index &&
+            index < ms->local_cpu_start_index + ms->local_cpus);
+}
+
 #endif /* SYSTEM_GVM_H */
diff --git a/system/cpus.c b/system/cpus.c
index 985732217f..39f8039210 100644
--- a/system/cpus.c
+++ b/system/cpus.c
@@ -23,6 +23,9 @@
  */
 
 #include "qemu/osdep.h"
+#ifdef CONFIG_GVM
+#include "system/gvm.h"
+#endif
 #include "qemu/coroutine-tls.h"
 #include "qapi/error.h"
 #include "exec/gdbstub.h"
@@ -374,11 +377,20 @@ void qemu_init_cpu_loop(void)
     qemu_cond_init(&qemu_pause_cond);
     qemu_mutex_init(&bql);
 
+#ifdef CONFIG_GVM
+    gvm_init_remote_cpus();
+#endif
+
     qemu_thread_get_self(&io_thread);
 }
 
 void run_on_cpu(CPUState *cpu, run_on_cpu_func func, run_on_cpu_data data)
 {
+#ifdef CONFIG_GVM
+    if (!gvm_cpu_is_local(cpu->cpu_index)) {
+        return;
+    }
+#endif
     do_run_on_cpu(cpu, func, data, &bql);
 }
 
@@ -554,6 +566,14 @@ void cpu_thread_signal_destroyed(CPUState *cpu)
 
 void cpu_pause(CPUState *cpu)
 {
+#ifdef CONFIG_GVM
+    if (!gvm_cpu_is_local(cpu->cpu_index)) {
+        /* A remote placeholder never executes guest code in this process. */
+        cpu->stop = false;
+        cpu->stopped = true;
+        return;
+    }
+#endif
     if (qemu_cpu_is_self(cpu)) {
         qemu_cpu_stop(cpu, true);
     } else {
@@ -628,7 +648,17 @@ void cpu_remove_sync(CPUState *cpu)
 {
     cpu->stop = true;
     cpu->unplug = true;
+#ifdef CONFIG_GVM
+    if (!gvm_enabled()) {
+        cpu_exit(cpu);
+    } else if (gvm_cpu_is_local(cpu->cpu_index)) {
+        qemu_cpu_kick(cpu);
+    } else {
+        gvm_notify_unplug();
+    }
+#else
     cpu_exit(cpu);
+#endif
     bql_unlock();
     qemu_thread_join(cpu->thread);
     bql_lock();
diff --git a/system/gvm.c b/system/gvm.c
index ead91a4a95..e657a6aa87 100644
--- a/system/gvm.c
+++ b/system/gvm.c
@@ -9,6 +9,8 @@
 #include "qemu/module.h"
 #include "qemu/option.h"
 #include "qemu/sockets.h"
+#include "qemu/thread.h"
+#include "hw/core/cpu.h"
 #include "system/gvm.h"
 
 static QemuOpts *gvm_opts;
@@ -114,3 +116,79 @@ void gvm_configure(MachineState *ms, bool incoming, bool preconfig_requested)
     ms->qemu_nums = nodes;
     ms->cluster_iplist = iplist;
 }
+
+/* Remote vCPU stop acknowledgements, protected by qemu_remote_mutex. */
+static int wait_remote_cpu_count;
+static unsigned int remote_cpu_wake_generation;
+static unsigned int remote_cpu_request_generation;
+static bool remote_cpu_request_in_progress;
+static QemuCond qemu_remote_cpu_cond;
+static QemuCond qemu_remote_cpu_ack_cond;
+static QemuMutex qemu_remote_mutex;
+
+void gvm_init_remote_cpus(void)
+{
+    qemu_cond_init(&qemu_remote_cpu_cond);
+    qemu_cond_init(&qemu_remote_cpu_ack_cond);
+    qemu_mutex_init(&qemu_remote_mutex);
+}
+
+void gvm_notify_unplug(void)
+{
+    qemu_mutex_lock(&qemu_remote_mutex);
+    remote_cpu_wake_generation++;
+    qemu_cond_broadcast(&qemu_remote_cpu_cond);
+    qemu_mutex_unlock(&qemu_remote_mutex);
+}
+
+/* Serialize remote placeholder stop acknowledgements by request generation. */
+void gvm_wait_for_unplug(CPUState *cpu)
+{
+    unsigned int generation = 0;
+
+    qemu_mutex_lock(&qemu_remote_mutex);
+    for (;;) {
+        while (generation == remote_cpu_wake_generation) {
+            qemu_cond_wait(&qemu_remote_cpu_cond, &qemu_remote_mutex);
+        }
+        if (cpu->unplug) {
+            break;
+        }
+        generation = remote_cpu_wake_generation;
+        cpu->stopped = true;
+        /* Removing another placeholder does not require an ack. */
+        if (remote_cpu_request_in_progress &&
+            generation == remote_cpu_request_generation) {
+            assert(wait_remote_cpu_count > 0);
+            if (--wait_remote_cpu_count == 0) {
+                qemu_cond_broadcast(&qemu_remote_cpu_ack_cond);
+            }
+        }
+    }
+    qemu_mutex_unlock(&qemu_remote_mutex);
+}
+
+void gvm_wake_remote_cpus(void)
+{
+    MachineState *ms = MACHINE(qdev_get_machine());
+
+    if (!gvm_enabled()) {
+        return;
+    }
+
+    qemu_mutex_lock(&qemu_remote_mutex);
+    /* Do not overwrite another caller's outstanding acknowledgement count. */
+    while (remote_cpu_request_in_progress) {
+        qemu_cond_wait(&qemu_remote_cpu_ack_cond, &qemu_remote_mutex);
+    }
+    remote_cpu_request_in_progress = true;
+    wait_remote_cpu_count = ms->smp.cpus - ms->local_cpus;
+    remote_cpu_request_generation = ++remote_cpu_wake_generation;
+    qemu_cond_broadcast(&qemu_remote_cpu_cond);
+    while (wait_remote_cpu_count > 0) {
+        qemu_cond_wait(&qemu_remote_cpu_ack_cond, &qemu_remote_mutex);
+    }
+    remote_cpu_request_in_progress = false;
+    qemu_cond_broadcast(&qemu_remote_cpu_ack_cond);
+    qemu_mutex_unlock(&qemu_remote_mutex);
+}
-- 
2.43.0


