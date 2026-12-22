Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289CA606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b=F46hr61S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg09Q-0002pn-6p; Tue, 22 Dec 2026 08:43:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <muliang.shou@sjtu.edu.cn>)
 id 1xfvW5-0003U2-GP
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:46:41 -0500
Received: from smtp186.sjtu.edu.cn ([202.120.2.186])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <muliang.shou@sjtu.edu.cn>)
 id 1xfvW2-0002rf-CX
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:46:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sjtu.edu.cn;
 s=default; t=1797929165;
 bh=z8rTaO/awVZ5MMu9HyXiYg3cVZjzwfRErhTlEE6zDPI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=F46hr61SaGdTpAE5skrC0NuACbEakJMb+nVRjHW8w2AJtBzCr+J5PU3mRjCluBnnk
 c+CG6YtkaI3l7M0KGHRKdF0crcchUlDx1/PrJFv2fMXhYX49WDEN3PCYTIi2U4xfY4
 ohieRABto3fypPrdBv0fe9Z3LrF4A5G1Ki7vyerZiMyyhFvQCz9Flml/l6mQpocNDQ
 N4huEYmlYnRl/wpn44VJJMxUWAdTwi/Uf8e4lUixkFLhmHV5YKLzyFY6ycd1HohBAR
 9iULbIhMy5k8cZ4mnD0mBvbNKho7iuS4fojBQEqoTDm2nqe3elUAc7lkU9ytbnhfRD
 2N1USt1C/xxyw==
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp186.sjtu.edu.cn (Postfix) with ESMTPS id 7D9B42FF5AA;
 Tue, 22 Dec 2026 08:46:05 +0000 (UTC)
Received: from mshou-H610M-K-DDR4.. (unknown [202.120.40.100])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id 980461435F7;
 Tue, 22 Dec 2026 16:46:04 +0800 (CST)
From: Muliang Shou <muliang.shou@sjtu.edu.cn>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, pbonzini@redhat.com, mtosatti@redhat.com,
 richard.henderson@linaro.org, mst@redhat.com, david@kernel.org,
 imammedo@redhat.com, cohuck@redhat.com, philmd@oss.qualcomm.com,
 zhao1.liu@intel.com, marcandre.lureau@redhat.com, berrange@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 liulingling@sjtu.edu.cn
Subject: [RFC PATCH 1/4] gvm: add shared memory and vCPU partitioning support
Date: Tue, 22 Dec 2026 16:45:55 +0800
Message-ID: <20261222084558.1329887-2-muliang.shou@sjtu.edu.cn>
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

Add the GVM build option and introduce -local-cpu to specify the
vCPUs assigned to the local QEMU instance while retaining the
guest CPU topology configured through -smp.

Add -shm-path to specify a shared backing file for guest RAM.

Add a MAINTAINERS entry for GiantVM.

Signed-off-by: Muliang Shou <muliang.shou@sjtu.edu.cn>
---
 MAINTAINERS                   |   7 ++
 backends/hostmem-ram.c        |  19 ++++++
 include/hw/core/boards.h      |  11 ++++
 include/system/gvm.h          |  19 ++++++
 meson.build                   |  16 +++++
 meson_options.txt             |   3 +
 qemu-options.hx               |  23 +++++++
 scripts/meson-buildoptions.sh |   3 +
 system/gvm.c                  | 116 ++++++++++++++++++++++++++++++++++
 system/vl.c                   |  27 ++++++++
 10 files changed, 244 insertions(+)
 create mode 100644 include/system/gvm.h
 create mode 100644 system/gvm.c

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..8719e4ac62 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3647,6 +3647,13 @@ F: backends/hostmem*.c
 F: include/system/hostmem.h
 F: docs/system/vm-templating.rst
 
+GiantVM
+M: Muliang Shou <muliang.shou@sjtu.edu.cn>
+M: Lingling Liu <liulingling@sjtu.edu.cn>
+S: Maintained
+F: include/system/gvm.h
+F: system/gvm.c
+
 Cryptodev Backends
 M: Gonglei <arei.gonglei@huawei.com>
 M: zhenwei pi <zhenwei.pi@linux.dev>
diff --git a/backends/hostmem-ram.c b/backends/hostmem-ram.c
index 6a507fad77..0e0c57ea82 100644
--- a/backends/hostmem-ram.c
+++ b/backends/hostmem-ram.c
@@ -12,6 +12,9 @@
 
 #include "qemu/osdep.h"
 #include "system/hostmem.h"
+#ifdef CONFIG_GVM
+#include "system/gvm.h"
+#endif
 #include "qapi/error.h"
 #include "qemu/module.h"
 #include "qom/object_interfaces.h"
@@ -31,6 +34,22 @@ ram_backend_memory_alloc(HostMemoryBackend *backend, Error **errp)
     ram_flags = backend->share ? RAM_SHARED : RAM_PRIVATE;
     ram_flags |= backend->reserve ? 0 : RAM_NORESERVE;
     ram_flags |= backend->guest_memfd_private ? RAM_GUEST_MEMFD_PRIVATE : 0;
+#ifdef CONFIG_GVM
+    if (gvm_enabled()) {
+        MachineState *ms = current_machine;
+
+        if (backend->guest_memfd_private) {
+            error_setg(errp, "GVM does not support guest_memfd");
+            return false;
+        }
+        ram_flags &= ~RAM_PRIVATE;
+        ram_flags |= RAM_SHARED | RAM_NAMED_FILE;
+        return memory_region_init_ram_from_file(&backend->mr, OBJECT(backend),
+                                                name, backend->size, 0,
+                                                ram_flags, ms->shm_path, 0,
+                                                errp);
+    }
+#endif
     return memory_region_init_ram_flags_nomigrate(&backend->mr, OBJECT(backend),
                                                   name, backend->size,
                                                   ram_flags, errp);
diff --git a/include/hw/core/boards.h b/include/hw/core/boards.h
index a45495db81..b38cadfeae 100644
--- a/include/hw/core/boards.h
+++ b/include/hw/core/boards.h
@@ -448,6 +448,17 @@ struct MachineState {
     struct NVDIMMState *nvdimms_state;
     struct NumaState *numa_state;
     bool acpi_spcr_enabled;
+
+#ifdef CONFIG_GVM
+    /* GVM: equal-sized vCPU partitions sharing guest RAM. */
+    bool gvm_enabled;
+    const char *shm_path;
+    int local_cpus;
+    int local_cpu_start_index;
+    int qemu_nums;
+    const char *cluster_iplist;
+#endif
+
     /*
      * Whether to change virtual machine accelerator handle upon
      * reset or not. Used only for debugging and testing purpose.
diff --git a/include/system/gvm.h b/include/system/gvm.h
new file mode 100644
index 0000000000..b55292851c
--- /dev/null
+++ b/include/system/gvm.h
@@ -0,0 +1,19 @@
+/*
+ * GiantVM configuration and vCPU coordination.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#ifndef SYSTEM_GVM_H
+#define SYSTEM_GVM_H
+
+#include "hw/core/boards.h"
+
+void gvm_parse_local_cpu(const char *arg);
+void gvm_set_shm_path(const char *path);
+void gvm_configure(MachineState *ms, bool incoming, bool preconfig_requested);
+
+static inline bool gvm_enabled(void)
+{
+    return current_machine && current_machine->gvm_enabled;
+}
+#endif /* SYSTEM_GVM_H */
diff --git a/meson.build b/meson.build
index 35e10d8cf1..1f3b9eeafc 100644
--- a/meson.build
+++ b/meson.build
@@ -2275,6 +2275,19 @@ endif
 config_host_data = configuration_data()
 
 config_host_data.set('CONFIG_HMP', have_hmp)
+if get_option('gvm')
+  if host_os != 'linux' or cpu != 'x86_64'
+    error('GVM requires an x86_64 Linux host')
+  endif
+  if target_dirs != ['x86_64-softmmu']
+    error('GVM requires x86_64-softmmu as the sole target')
+  endif
+  if 'CONFIG_KVM' not in accelerators
+    error('GVM requires KVM support')
+  endif
+endif
+config_host_data.set('CONFIG_GVM', get_option('gvm'))
+
 config_host_data.set('CONFIG_HAVE_RUST', have_rust)
 audio_drivers_selected = []
 if have_system
@@ -3737,6 +3750,9 @@ qom_ss = ss.source_set()
 system_ss = ss.source_set()
 specific_fuzz_ss = ss.source_set()
 specific_ss = ss.source_set()
+if get_option('gvm')
+  system_ss.add(files('system/gvm.c'))
+endif
 rust_devices_ss = ss.source_set()
 stub_ss = ss.source_set()
 trace_ss = ss.source_set()
diff --git a/meson_options.txt b/meson_options.txt
index ada233473e..f620dd69f6 100644
--- a/meson_options.txt
+++ b/meson_options.txt
@@ -509,3 +509,6 @@ option('tcg_tests_cross_cc_xtensaeb', type: 'string',
        description: 'cc for xtensaeb tcg tests')
 option('tcg_tests_cross_cflags_xtensaeb', type: 'string',
        description: 'cflags for xtensaeb tcg tests')
+
+option('gvm', type: 'boolean', value: false,
+       description: 'GiantVM support')
diff --git a/qemu-options.hx b/qemu-options.hx
index 5fe9d73eaa..9ff7cc4042 100644
--- a/qemu-options.hx
+++ b/qemu-options.hx
@@ -10,6 +10,29 @@ HXCOMM HXCOMM can be used for comments, discarded from both rST and C.
 
 DEFHEADING(Standard options:)
 
+#ifdef CONFIG_GVM
+DEF("local-cpu", HAS_ARG, QEMU_OPTION_local_cpu,
+    "-local-cpu cpus=n,start=n,iplist=\"addresses\"\n"
+    "                select the vCPUs to run locally for GVM\n",
+    QEMU_ARCH_I386)
+SRST
+``-local-cpu cpus=n,start=n,iplist="addresses"``
+    Run ``cpus`` vCPUs locally, beginning at vCPU index ``start``.
+    Use the same guest configuration and space-separated list of IPv4
+    addresses in node order for all instances. Assign each instance a
+    distinct, aligned vCPU range of equal size.
+    GVM requires a matching KVM kernel with interrupt forwarding support.
+ERST
+
+DEF("shm-path", HAS_ARG, QEMU_OPTION_shm_path,
+    "-shm-path FILE  shared guest RAM for GVM\n", QEMU_ARCH_I386)
+SRST
+``-shm-path FILE``
+    Map the same backing file for guest RAM in all GVM instances.
+    Requires ``-local-cpu``. Use only trusted peers on a trusted network.
+ERST
+#endif
+
 DEF("help", 0, QEMU_OPTION_h,
     "-h or -help     display this help and exit\n", QEMU_ARCH_ALL)
 SRST
diff --git a/scripts/meson-buildoptions.sh b/scripts/meson-buildoptions.sh
index 0f8b56bd7f..7fc668de7f 100644
--- a/scripts/meson-buildoptions.sh
+++ b/scripts/meson-buildoptions.sh
@@ -44,6 +44,7 @@ meson_options_help() {
   printf "%s\n" '                           (choices: auto/disabled/enabled/internal/system)'
   printf "%s\n" '  --enable-fuzzing         build fuzzing targets'
   printf "%s\n" '  --enable-gcov            Enable coverage tracking.'
+  printf "%s\n" '  --enable-gvm             GiantVM support'
   printf "%s\n" '  --enable-lto             Use link time optimization'
   printf "%s\n" '  --enable-malloc=CHOICE   choose memory allocator to use [system] (choices:'
   printf "%s\n" '                           jemalloc/system/tcmalloc)'
@@ -349,6 +350,8 @@ _meson_option_parse() {
     --disable-guest-agent) printf "%s" -Dguest_agent=disabled ;;
     --enable-guest-agent-msi) printf "%s" -Dguest_agent_msi=enabled ;;
     --disable-guest-agent-msi) printf "%s" -Dguest_agent_msi=disabled ;;
+    --enable-gvm) printf "%s" -Dgvm=true ;;
+    --disable-gvm) printf "%s" -Dgvm=false ;;
     --enable-hexagon-idef-parser) printf "%s" -Dhexagon_idef_parser=true ;;
     --disable-hexagon-idef-parser) printf "%s" -Dhexagon_idef_parser=false ;;
     --enable-hmp) printf "%s" -Dhmp=enabled ;;
diff --git a/system/gvm.c b/system/gvm.c
new file mode 100644
index 0000000000..ead91a4a95
--- /dev/null
+++ b/system/gvm.c
@@ -0,0 +1,116 @@
+/*
+ * GiantVM configuration and vCPU coordination.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include "qemu/osdep.h"
+#include "qemu/config-file.h"
+#include "qemu/error-report.h"
+#include "qemu/module.h"
+#include "qemu/option.h"
+#include "qemu/sockets.h"
+#include "system/gvm.h"
+
+static QemuOpts *gvm_opts;
+static const char *gvm_shm_path;
+
+static QemuOptsList qemu_local_cpu_opts = {
+    .name = "local-cpu",
+    .implied_opt_name = "cpus",
+    .merge_lists = true,
+    .head = QTAILQ_HEAD_INITIALIZER(qemu_local_cpu_opts.head),
+    .desc = {
+        { .name = "cpus", .type = QEMU_OPT_NUMBER },
+        { .name = "start", .type = QEMU_OPT_NUMBER },
+        { .name = "iplist", .type = QEMU_OPT_STRING },
+        { /* end of list */ }
+    },
+};
+
+static void gvm_register_opts(void)
+{
+    qemu_add_opts(&qemu_local_cpu_opts);
+}
+opts_init(gvm_register_opts);
+
+void gvm_parse_local_cpu(const char *arg)
+{
+    if (gvm_opts) {
+        error_report("-local-cpu may only be specified once");
+        exit(EXIT_FAILURE);
+    }
+    gvm_opts = qemu_opts_parse_noisily(&qemu_local_cpu_opts, arg, false);
+    if (!gvm_opts) {
+        exit(EXIT_FAILURE);
+    }
+}
+
+void gvm_set_shm_path(const char *path)
+{
+    gvm_shm_path = path;
+}
+
+/* Called after machine options, before accelerator and RAM initialization. */
+void gvm_configure(MachineState *ms, bool incoming, bool preconfig_requested)
+{
+    uint64_t count, start;
+    g_auto(GStrv) tokens = NULL;
+    const char *iplist;
+    unsigned int nodes = 0;
+    int i;
+
+    if (!gvm_opts) {
+        if (gvm_shm_path) {
+            error_report("-shm-path requires -local-cpu");
+            exit(EXIT_FAILURE);
+        }
+        return;
+    }
+
+    count = qemu_opt_get_number(gvm_opts, "cpus", 0);
+    start = qemu_opt_get_number(gvm_opts, "start", 0);
+    iplist = qemu_opt_get(gvm_opts, "iplist");
+    if (!gvm_shm_path || !*gvm_shm_path || !iplist || !*iplist) {
+        error_report("GVM requires -shm-path and two peer IPv4 addresses");
+        exit(EXIT_FAILURE);
+    }
+    if (!object_dynamic_cast(OBJECT(ms), "generic-pc-machine") ||
+        ms->smp.max_cpus != ms->smp.cpus || ms->memdev ||
+        ms->ram_slots || ms->cgs || incoming || preconfig_requested ||
+        ms->ram_size != ms->maxram_size) {
+        error_report("GVM requires a PC with fixed CPUs and RAM; explicit "
+                     "memory backends, incoming migration and preconfig "
+                     "are not supported");
+        exit(EXIT_FAILURE);
+    }
+    if (!count || count > ms->smp.cpus / 2 ||
+        count * 2 != ms->smp.cpus || (start != 0 && start != count)) {
+        error_report("GVM requires two equal, aligned vCPU partitions");
+        exit(EXIT_FAILURE);
+    }
+
+    tokens = g_strsplit_set(iplist, " \t\n\r\v\f", -1);
+    for (i = 0; tokens[i]; i++) {
+        struct in_addr address;
+
+        if (!*tokens[i]) {
+            continue;
+        }
+        if (inet_pton(AF_INET, tokens[i], &address) != 1) {
+            error_report("GVM peer address is not IPv4: %s", tokens[i]);
+            exit(EXIT_FAILURE);
+        }
+        nodes++;
+    }
+    if (nodes != 2) {
+        error_report("GVM requires exactly two peer addresses");
+        exit(EXIT_FAILURE);
+    }
+
+    ms->gvm_enabled = true;
+    ms->shm_path = gvm_shm_path;
+    ms->local_cpus = count;
+    ms->local_cpu_start_index = start;
+    ms->qemu_nums = nodes;
+    ms->cluster_iplist = iplist;
+}
diff --git a/system/vl.c b/system/vl.c
index 7ae6a8298f..68bce49660 100644
--- a/system/vl.c
+++ b/system/vl.c
@@ -144,6 +144,9 @@
 #include "qemu/guest-random.h"
 #include "qemu/keyval.h"
 #include "memory-internal.h"
+#ifdef CONFIG_GVM
+#include "system/gvm.h"
+#endif
 
 #define MAX_VIRTIO_CONSOLES 1
 
@@ -3710,6 +3713,14 @@ void qemu_init(int argc, char **argv)
             case QEMU_OPTION_enable_sync_profile:
                 qsp_enable();
                 break;
+#ifdef CONFIG_GVM
+            case QEMU_OPTION_local_cpu:
+                gvm_parse_local_cpu(optarg);
+                break;
+            case QEMU_OPTION_shm_path:
+                gvm_set_shm_path(optarg);
+                break;
+#endif
             case QEMU_OPTION_nouserconfig:
                 /* Nothing to be parsed here. Especially, do not error out below. */
                 break;
@@ -3824,6 +3835,9 @@ void qemu_init(int argc, char **argv)
     qemu_apply_machine_options(machine_opts_dict);
     qobject_unref(machine_opts_dict);
     phase_advance(PHASE_MACHINE_CREATED);
+#ifdef CONFIG_GVM
+    gvm_configure(current_machine, incoming != NULL, preconfig_requested);
+#endif
 
     /*
      * Note: uses machine properties such as kernel-irqchip, must run
@@ -3831,6 +3845,12 @@ void qemu_init(int argc, char **argv)
      */
     configure_accelerators(argv[0]);
     phase_advance(PHASE_ACCEL_CREATED);
+#ifdef CONFIG_GVM
+    if (gvm_enabled() && !kvm_enabled()) {
+        error_report("GVM requires the KVM accelerator");
+        exit(EXIT_FAILURE);
+    }
+#endif
 
     /*
      * Beware, QOM objects created before this point miss global and
@@ -3877,6 +3897,13 @@ void qemu_init(int argc, char **argv)
 
     qemu_resolve_machine_memdev();
     parse_numa_opts(current_machine);
+#ifdef CONFIG_GVM
+    if (gvm_enabled() && current_machine->numa_state &&
+        current_machine->numa_state->num_nodes) {
+        error_report("GVM does not support NUMA");
+        exit(EXIT_FAILURE);
+    }
+#endif
 
     if (vmstate_dump_file) {
         /* dump and exit */
-- 
2.43.0


