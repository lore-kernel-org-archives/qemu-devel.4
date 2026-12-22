Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA195606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b=vUvhS3o7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg09O-0002oh-05; Tue, 22 Dec 2026 08:43:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <muliang.shou@sjtu.edu.cn>)
 id 1xfvWi-0003XW-PW
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:47:20 -0500
Received: from smtp186.sjtu.edu.cn ([202.120.2.186])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <muliang.shou@sjtu.edu.cn>)
 id 1xfvWd-0000EP-0I
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:47:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sjtu.edu.cn;
 s=default; t=1797929166;
 bh=vkVbGbT1k+dFmg06ozrRoTVFhbjf/QqdqvBsZoFQu6g=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=vUvhS3o7wcR2NTV+VTzbNbDdJwbeya4TJ6bpMS7Gqefwl0W4uezb1SUIHwvGTMTu0
 wYe9L3KK1W+OoxwIPKpjsJ0bnnO4DSZGPPLys3U5A4+RQnFK9d4pzDAxns3aAjOhbw
 GFbgvNH6VlYejxwW/sEJseBZEm7FijzPThNoyJv0ln3qUwsOk0AIZeQYAD1em1oosp
 vGa0Wdt8tdokqR3Zh4saltFdDCgLRb5LNr4zBaRY3Q5EHvAsj6jlphjRzMVowgE+z8
 DqLIEo3w4D27Byl+UR0K8lDfBHnrhTuncouHoXwDsWfirQfbgJ2Cuap4Cv+CjSMA0F
 NyeOvHumOb06g==
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp186.sjtu.edu.cn (Postfix) with ESMTPS id 2293E2FF601;
 Tue, 22 Dec 2026 08:46:06 +0000 (UTC)
Received: from mshou-H610M-K-DDR4.. (unknown [202.120.40.100])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id 40ADA143655;
 Tue, 22 Dec 2026 16:46:05 +0800 (CST)
From: Muliang Shou <muliang.shou@sjtu.edu.cn>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, pbonzini@redhat.com, mtosatti@redhat.com,
 richard.henderson@linaro.org, mst@redhat.com, david@kernel.org,
 imammedo@redhat.com, cohuck@redhat.com, philmd@oss.qualcomm.com,
 zhao1.liu@intel.com, marcandre.lureau@redhat.com, berrange@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 liulingling@sjtu.edu.cn
Subject: [RFC PATCH 4/4] gvm: add cross-node I/O and interrupt forwarding
Date: Tue, 22 Dec 2026 16:45:58 +0800
Message-ID: <20261222084558.1329887-5-muliang.shou@sjtu.edu.cn>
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

Introduce the GVM router to forward device I/O and interrupts
across nodes while reusing existing QEMU device models.

Use the KVM interrupt forwarding interface to relay IPIs across
nodes with in-kernel LAPIC emulation.

Signed-off-by: Muliang Shou <muliang.shou@sjtu.edu.cn>
---
 MAINTAINERS           |   2 +
 accel/kvm/kvm-all.c   |  61 +++
 gvm-router.c          | 993 ++++++++++++++++++++++++++++++++++++++++++
 gvm-router.h          |  38 ++
 hw/i386/kvm/clock.c   |  26 ++
 hw/i386/vapic.c       |  17 +
 hw/intc/ioapic.c      |  12 +
 include/system/gvm.h  |  10 +
 meson.build           |   1 +
 system/runstate.c     |  38 ++
 system/vl.c           |   5 +
 target/i386/kvm/kvm.c |  26 ++
 12 files changed, 1229 insertions(+)
 create mode 100644 gvm-router.c
 create mode 100644 gvm-router.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 8719e4ac62..7a7e3b8121 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3651,6 +3651,8 @@ GiantVM
 M: Muliang Shou <muliang.shou@sjtu.edu.cn>
 M: Lingling Liu <liulingling@sjtu.edu.cn>
 S: Maintained
+F: gvm-router.c
+F: gvm-router.h
 F: include/system/gvm.h
 F: system/gvm.c
 
diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
index 411f28dde2..3e33724d55 100644
--- a/accel/kvm/kvm-all.c
+++ b/accel/kvm/kvm-all.c
@@ -57,6 +57,11 @@
 
 #include "hw/core/boards.h"
 #include "system/stats.h"
+#ifdef CONFIG_GVM
+#include "hw/core/cpu.h"
+#include "gvm-router.h"
+#include "system/gvm.h"
+#endif
 
 /* This check must be after config-host.h is included */
 #ifdef CONFIG_EVENTFD
@@ -2215,6 +2220,11 @@ void kvm_irqchip_commit_routes(KVMState *s)
 
     s->irq_routes->flags = 0;
     trace_kvm_irqchip_commit_routes();
+#ifdef CONFIG_GVM
+    if (gvm_router_is_ready() && gvm_is_bsp()) {
+        gvm_router_forward_irq_routes(s->irq_routes);
+    }
+#endif
     ret = kvm_vm_ioctl(s, KVM_SET_GSI_ROUTING, s->irq_routes);
     assert(ret == 0);
 }
@@ -3138,18 +3148,48 @@ void kvm_set_sigmask_len(KVMState *s, unsigned int sigmask_len)
     s->sigmask_len = sigmask_len;
 }
 
+#ifdef CONFIG_GVM
+static void kvm_gvm_flush_remote_coalesced_io(void)
+{
+    struct kvm_coalesced_mmio_ring *ring = kvm_state->coalesced_mmio_ring;
+
+    if (ring && ring->first != ring->last) {
+        /* Serialize the shared ring consumer, as for local MMIO dispatch. */
+        bql_lock();
+        kvm_flush_coalesced_mmio_buffer();
+        bql_unlock();
+    }
+}
+#endif
+
 static void kvm_handle_io(uint16_t port, MemTxAttrs attrs, void *data, int direction,
                           int size, uint32_t count)
 {
     int i;
     uint8_t *ptr = data;
 
+#ifdef CONFIG_GVM
+    if (gvm_is_ap()) {
+        kvm_gvm_flush_remote_coalesced_io();
+        gvm_router_forward_pio(port, attrs, data, direction, size, count,
+                               false);
+        return;
+    }
+#endif
+
     for (i = 0; i < count; i++) {
         address_space_rw(&address_space_io, port, attrs,
                          ptr, size,
                          direction == KVM_EXIT_IO_OUT);
         ptr += size;
     }
+
+#ifdef CONFIG_GVM
+    if (gvm_enabled() && direction == KVM_EXIT_IO_OUT) {
+        gvm_router_forward_pio(port, attrs, data, direction, size, count,
+                               true);
+    }
+#endif
 }
 
 static int kvm_handle_internal_error(CPUState *cpu, struct kvm_run *run)
@@ -3196,6 +3236,10 @@ void kvm_flush_coalesced_mmio_buffer(void)
             if (ent->len > sizeof(ent->data)) {
                 warn_report("coalesced MMIO entry has invalid len %u",
                             ent->len);
+#ifdef CONFIG_GVM
+            } else if (gvm_is_ap()) {
+                gvm_router_forward_coalesced_io(ent);
+#endif
             } else {
                 as = ent->pio == 1 ? &address_space_io : &address_space_memory;
                 address_space_write(as, ent->phys_addr, MEMTXATTRS_UNSPECIFIED,
@@ -3543,6 +3587,16 @@ int kvm_cpu_exec(CPUState *cpu)
             ret = 0;
             break;
         case KVM_EXIT_MMIO:
+#ifdef CONFIG_GVM
+            if (gvm_is_ap()) {
+                kvm_gvm_flush_remote_coalesced_io();
+                gvm_router_forward_mmio(run->mmio.phys_addr, attrs,
+                                        run->mmio.data, run->mmio.len,
+                                        run->mmio.is_write);
+                ret = 0;
+                break;
+            }
+#endif
             /* Called outside BQL */
             address_space_rw(&address_space_memory,
                              run->mmio.phys_addr, attrs,
@@ -3555,6 +3609,13 @@ int kvm_cpu_exec(CPUState *cpu)
             ret = EXCP_INTERRUPT;
             break;
         case KVM_EXIT_SHUTDOWN:
+#ifdef CONFIG_GVM
+            if (gvm_enabled()) {
+                cpu_stop_current();
+                ret = 0;
+                break;
+            }
+#endif
             qemu_system_reset_request(SHUTDOWN_CAUSE_GUEST_RESET);
             ret = EXCP_INTERRUPT;
             break;
diff --git a/gvm-router.c b/gvm-router.c
new file mode 100644
index 0000000000..ffaa1a548e
--- /dev/null
+++ b/gvm-router.c
@@ -0,0 +1,993 @@
+/*
+ * GiantVM I/O and interrupt routing.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include "qemu/osdep.h"
+#include "qemu/thread.h"
+#include "qemu/sockets.h"
+#include "io/channel-socket.h"
+#include "system/kvm.h"
+#include "system/runstate.h"
+#include <linux/kvm.h>
+
+#include "system/system.h"
+
+#include "qapi/error.h"
+#include "qemu/error-report.h"
+#include "migration/migration.h"
+#include "migration/qemu-file.h"
+
+#include "hw/intc/ioapic.h"
+#include "hw/core/cpu.h"
+
+#include "system/memory.h"
+#include "system/address-spaces.h"
+#include "system/cpus.h"
+
+#include "gvm-router.h"
+#include "system/gvm.h"
+#include "hw/core/boards.h"
+
+#define GVM_ROUTER_DEFAULT_PORT 40000
+#define GVM_ROUTER_CPU_INDEX_ANY -1
+#define GVM_ROUTER_IRQ_ROUTES_ACK 99
+#define GVM_ROUTER_CONNECT_RETRY_US 100000
+
+int gvm_kvm_enable_irq_forwarding(void)
+{
+    int ret;
+
+    /* Check the requested mode before the irqchip is created. */
+    if (!kvm_kernel_irqchip_allowed() || !kvm_kernel_irqchip_split() ||
+        kvm_check_extension(kvm_state, KVM_CAP_X86_DSM_IRQ_FORWARD) <= 0) {
+        error_report("GVM requires split irqchip and unified IRQ "
+                     "forwarding support from the matching kernel");
+        return -ENOTSUP;
+    }
+    ret = kvm_vm_enable_cap(kvm_state, KVM_CAP_X86_DSM_IRQ_FORWARD, 0);
+    if (ret < 0) {
+        error_report("Cannot enable GVM IRQ forwarding: %s", strerror(-ret));
+    }
+    return ret;
+}
+
+static int gvm_kvm_inject_x2apic(int cpu_index, uint64_t data)
+{
+    struct kvm_x2apic_params x2apic = {
+        .vcpu_id = cpu_index,
+        .data = data,
+    };
+
+    return kvm_vm_ioctl(kvm_state, KVM_DSM_X2APIC, &x2apic);
+}
+
+static int gvm_kvm_inject_ipi(int cpu_index, uint32_t val, uint32_t val2,
+                              uint32_t dest_id)
+{
+    struct kvm_dipi_params dipi = {
+        .vcpu_id = cpu_index,
+        .val = val,
+        .val2 = val2,
+        .dest_id = dest_id,
+    };
+
+    return kvm_vm_ioctl(kvm_state, KVM_DSM_IPI, &dipi);
+}
+
+static int gvm_kvm_set_apic_base(int cpu_index, int host, uint32_t index,
+                                 uint64_t data)
+{
+    struct kvm_apic_base_params x2_base = {
+        .vcpu_id = cpu_index,
+        .host = (bool)host,
+        .index = index,
+        .data = data,
+    };
+
+    return kvm_vm_ioctl(kvm_state, KVM_DSM_APIC_BASE, &x2_base);
+}
+
+static uint64_t gvm_kvm_get_clock(void)
+{
+    struct kvm_clock_data data = {};
+    int ret = kvm_vm_ioctl(kvm_state, KVM_GET_CLOCK, &data);
+
+    if (ret < 0) {
+        error_report("KVM_GET_CLOCK failed: %s", strerror(-ret));
+        abort();
+    }
+    return data.clock;
+}
+
+static char **router_hosts;
+static uint32_t router_hosts_num;
+
+static QEMUFile **req_files;
+static QEMUFile **rsp_files;
+static QIOChannelSocket *router_listener;
+static guint router_watch_id;
+static GSList *router_connections;
+static bool router_stopping;
+
+struct GvmRouterLoopArgs {
+    QEMUFile *req_file;
+    QEMUFile *rsp_file;
+    QIOChannel *channel;
+};
+
+typedef struct GvmRouterConnection {
+    struct GvmRouterLoopArgs io;
+    QemuThread thread;
+} GvmRouterConnection;
+
+static QemuMutex gvm_router_io_mutex;
+static bool router_ready;
+
+bool gvm_router_is_ready(void)
+{
+    return qatomic_read(&router_ready) && !qatomic_read(&router_stopping);
+}
+
+static int router_parse_iplist(const char *cluster_iplist)
+{
+    GPtrArray *hosts;
+    gchar **tokens;
+    int i;
+
+    if (cluster_iplist == NULL) {
+        return -EINVAL;
+    }
+
+    if (router_hosts != NULL) {
+        return -EALREADY;
+    }
+
+    hosts = g_ptr_array_new_with_free_func(g_free);
+    tokens = g_strsplit_set(cluster_iplist, " \t\n\r\v\f", -1);
+
+    for (i = 0; tokens[i] != NULL; i++) {
+        struct in_addr address;
+
+        if (tokens[i][0] == '\0') {
+            continue;
+        }
+
+        if (inet_pton(AF_INET, tokens[i], &address) != 1) {
+            g_strfreev(tokens);
+            g_ptr_array_free(hosts, TRUE);
+            return -EINVAL;
+        }
+
+        g_ptr_array_add(hosts, g_strdup(tokens[i]));
+    }
+
+    g_strfreev(tokens);
+
+    if (hosts->len == 0) {
+        g_ptr_array_free(hosts, TRUE);
+        return -EINVAL;
+    }
+
+    router_hosts_num = hosts->len;
+    router_hosts = (char **)g_ptr_array_free(hosts, FALSE);
+    return 0;
+}
+
+/*
+ * The AP sends device accesses and EOIs to the BSP. The BSP mirrors
+ * selected PIO writes and forwards IRQ levels and routing updates to the AP.
+ * Either node can forward IPIs and request a reset or shutdown.
+ */
+enum GvmRouterMessageType {
+    GVM_ROUTER_PIO = 1,
+    GVM_ROUTER_MMIO,
+    GVM_ROUTER_SIPI,
+    GVM_ROUTER_X2APIC,
+    GVM_ROUTER_APIC_BASE,
+    GVM_ROUTER_IOAPIC_INI,
+    GVM_ROUTER_IOAPIC,
+    GVM_ROUTER_KVMCLOCK,
+    GVM_ROUTER_INI_ROUTER,
+    GVM_ROUTER_SHUTDOWN,
+    GVM_ROUTER_RESET,
+};
+
+static void router_handle_pio(uint16_t port, MemTxAttrs attrs, void *data,
+                              int direction, int size, uint32_t count)
+{
+    int i;
+    uint8_t *ptr = data;
+
+    for (i = 0; i < count; i++) {
+        address_space_rw(&address_space_io, port, attrs, ptr, size,
+                         direction == KVM_EXIT_IO_OUT);
+        ptr += size;
+    }
+}
+
+static void *io_router_loop(void *arg)
+{
+    uint16_t type;
+    int cpu_index;
+    int ret;
+
+    /* Port I/O */
+    uint16_t port;
+    MemTxAttrs attrs;
+    int direction;
+    int size;
+    uint32_t count;
+
+    /* Memory-mapped I/O */
+    hwaddr addr;
+    bool is_write;
+    int len;
+
+    /* Interrupts */
+    uint32_t val;
+    uint32_t val2;
+    uint32_t dest_id;
+    int isrv;
+
+    uint64_t kvmclock;
+    uint64_t x2data;
+
+    int host;
+    uint32_t base_index;
+    uint64_t base_data;
+
+    void *data;
+    struct GvmRouterLoopArgs *argp = (struct GvmRouterLoopArgs *)arg;
+    QEMUFile *req_file = argp->req_file;
+    QEMUFile *rsp_file = argp->rsp_file;
+
+    while (1) {
+        type = qemu_get_be16(req_file);
+        if (!type || qatomic_read(&router_stopping)) {
+            break;
+        }
+
+        cpu_index = qemu_get_sbe32(req_file);
+        if (cpu_index != GVM_ROUTER_CPU_INDEX_ANY) {
+            /* Device emulation may need the issuing vCPU's context. */
+            current_cpu = qemu_get_cpu(cpu_index);
+        }
+        switch (type) {
+        case GVM_ROUTER_PIO:
+            port = qemu_get_be16(req_file);
+            qemu_get_buffer(req_file, (uint8_t *)&attrs, sizeof(attrs));
+            direction = qemu_get_sbe32(req_file);
+            size = qemu_get_sbe32(req_file);
+            count = qemu_get_be32(req_file);
+            data = malloc(count * size);
+            qemu_get_buffer(req_file, data, count * size);
+
+            router_handle_pio(port, attrs, data, direction, size, count);
+
+            if (direction == KVM_EXIT_IO_IN) {
+                qemu_put_buffer(rsp_file, data, count * size);
+                qemu_fflush(rsp_file);
+            }
+            free(data);
+            break;
+
+        case GVM_ROUTER_MMIO:
+            addr = qemu_get_be64(req_file);
+            qemu_get_buffer(req_file, (uint8_t *)&attrs, sizeof(attrs));
+            len = qemu_get_sbe32(req_file);
+            is_write = qemu_get_sbe32(req_file) ? true : false;
+            data = malloc(len);
+            qemu_get_buffer(req_file, data, len);
+
+            address_space_rw(&address_space_memory, addr, attrs, data, len,
+                             is_write);
+
+            if (!is_write) {
+                qemu_put_buffer(rsp_file, data, len);
+                qemu_fflush(rsp_file);
+            }
+
+            free(data);
+            break;
+        case GVM_ROUTER_X2APIC:
+            x2data = qemu_get_be64(req_file);
+            ret = gvm_kvm_inject_x2apic(cpu_index, x2data);
+            if (ret < 0) {
+                error_report("KVM DSM x2APIC injection for vCPU %d "
+                             "failed: %s",
+                             cpu_index, strerror(-ret));
+            }
+            break;
+        case GVM_ROUTER_SIPI:
+            val = qemu_get_sbe32(req_file);
+            val2 = qemu_get_sbe32(req_file);
+            dest_id = qemu_get_be32(req_file);
+            ret = gvm_kvm_inject_ipi(cpu_index, val, val2, dest_id);
+            if (ret < 0) {
+                error_report("KVM DSM IPI injection for vCPU %d failed: %s",
+                             cpu_index, strerror(-ret));
+            }
+            break;
+        case GVM_ROUTER_APIC_BASE:
+            host = qemu_get_sbe32(req_file);
+            base_index = qemu_get_be32(req_file);
+            base_data = qemu_get_be64(req_file);
+            ret = gvm_kvm_set_apic_base(cpu_index, host, base_index, base_data);
+            if (ret < 0) {
+                error_report("KVM DSM APIC base update for vCPU %d "
+                             "failed: %s",
+                             cpu_index, strerror(-ret));
+            }
+            break;
+        case GVM_ROUTER_IOAPIC_INI:
+            val = qemu_get_sbe32(req_file);
+            val2 = qemu_get_sbe32(req_file);
+            kvm_set_irq(kvm_state, val, val2);
+            break;
+        case GVM_ROUTER_IOAPIC:
+            isrv = qemu_get_sbe32(req_file);
+            ioapic_eoi_broadcast(isrv);
+            break;
+
+        case GVM_ROUTER_INI_ROUTER:
+            uint32_t nr = qemu_get_be32(req_file);
+            uint32_t flags = qemu_get_be32(req_file);
+
+            struct kvm_irq_routing *routing = malloc(
+                sizeof(*routing) + nr * sizeof(struct kvm_irq_routing_entry));
+            routing->nr = nr;
+            routing->flags = flags;
+
+            for (int i = 0; i < nr; i++) {
+                struct kvm_irq_routing_entry *entry = &(routing->entries[i]);
+                entry->gsi = qemu_get_be32(req_file);
+                entry->type = qemu_get_be32(req_file);
+                entry->flags = qemu_get_be32(req_file);
+                entry->pad = qemu_get_be32(req_file);
+
+                switch (entry->type) {
+                case KVM_IRQ_ROUTING_IRQCHIP: {
+                    entry->u.irqchip.irqchip = qemu_get_be32(req_file);
+                    entry->u.irqchip.pin = qemu_get_be32(req_file);
+                    break;
+                }
+                case KVM_IRQ_ROUTING_MSI: {
+                    entry->u.msi.address_lo = qemu_get_be32(req_file);
+                    entry->u.msi.address_hi = qemu_get_be32(req_file);
+                    entry->u.msi.data = qemu_get_be32(req_file);
+                    entry->u.msi.pad = qemu_get_be32(req_file);
+                    break;
+                }
+                default:
+                    error_report("GVM: unsupported IRQ routing type %u",
+                                 entry->type);
+                    exit(1);
+                }
+            }
+            kvm_vm_ioctl(kvm_state, KVM_SET_GSI_ROUTING, routing);
+            qemu_put_be32(rsp_file, GVM_ROUTER_IRQ_ROUTES_ACK);
+            qemu_fflush(rsp_file);
+            free(routing);
+            break;
+
+        case GVM_ROUTER_KVMCLOCK:
+            kvmclock = gvm_kvm_get_clock();
+            qemu_put_be64(rsp_file, kvmclock);
+            qemu_fflush(rsp_file);
+            break;
+
+        case GVM_ROUTER_SHUTDOWN:
+            qemu_system_shutdown_request(SHUTDOWN_CAUSE_GUEST_SHUTDOWN);
+            break;
+        case GVM_ROUTER_RESET:
+            qemu_system_reset_request(SHUTDOWN_CAUSE_GUEST_RESET);
+            break;
+
+        default:
+            error_report("GVM: unknown I/O router message type %u", type);
+            exit(1);
+        }
+
+        if (type >= GVM_ROUTER_SHUTDOWN) {
+            break;
+        }
+    }
+    return NULL;
+}
+
+static SocketAddress *gvm_router_get_address(int node_index)
+{
+    SocketAddress *addr;
+
+    if (node_index < 0 || node_index >= router_hosts_num) {
+        error_report("GVM: invalid router node index %d", node_index);
+        return NULL;
+    }
+
+    addr = g_new0(SocketAddress, 1);
+    addr->type = SOCKET_ADDRESS_TYPE_INET;
+    addr->u.inet = (InetSocketAddress){
+        .host = g_strdup(router_hosts[node_index]),
+        .port = g_strdup_printf("%d", GVM_ROUTER_DEFAULT_PORT + node_index),
+        .has_ipv4 = true,
+        .ipv4 = true,
+    };
+    return addr;
+}
+
+static gboolean io_router_accept_connection(QIOChannel *ioc,
+                                            GIOCondition condition,
+                                            gpointer user_data)
+{
+    QIOChannelSocket *sioc;
+    QIOChannel *channel;
+    Error *err = NULL;
+    GvmRouterConnection *connection;
+
+    if (qatomic_read(&router_stopping)) {
+        return G_SOURCE_REMOVE;
+    }
+
+    sioc = qio_channel_socket_accept(QIO_CHANNEL_SOCKET(ioc), &err);
+    if (!sioc) {
+        error_report("could not accept io router connection (%s)",
+                     error_get_pretty(err));
+        exit(1);
+    }
+
+    channel = QIO_CHANNEL(sioc);
+    qio_channel_set_name(channel, "io-router-connection-channel");
+
+    connection = g_new0(GvmRouterConnection, 1);
+    struct GvmRouterLoopArgs *arg = &connection->io;
+    arg->req_file = qemu_file_new_input(channel);
+    arg->rsp_file = qemu_file_get_return_path(arg->req_file);
+    arg->channel = channel;
+
+    router_connections = g_slist_prepend(router_connections, connection);
+    qemu_thread_create(&connection->thread, "io-router-connection",
+                       io_router_loop, arg, QEMU_THREAD_JOINABLE);
+
+    return true;
+}
+
+static void gvm_router_connect_peer(int node_index)
+{
+    g_autoptr(SocketAddress) addr = gvm_router_get_address(node_index);
+    QIOChannel *channel;
+    Error *err = NULL;
+
+    if (!addr) {
+        return;
+    }
+    info_report("GVM: connecting to node %d at %s:%s", node_index,
+                addr->u.inet.host, addr->u.inet.port);
+    channel = QIO_CHANNEL(qio_channel_socket_new());
+    qio_channel_set_name(QIO_CHANNEL(channel), "io-send");
+
+    while (true) {
+        if (qio_channel_socket_connect_sync(QIO_CHANNEL_SOCKET(channel),
+                                            addr, &err) == 0) {
+            break;
+        }
+        error_free(err);
+        err = NULL;
+        usleep(GVM_ROUTER_CONNECT_RETRY_US);
+    }
+
+    qio_channel_set_delay(channel, false);
+    req_files[node_index] = qemu_file_new_output(channel);
+    rsp_files[node_index] = qemu_file_get_return_path(req_files[node_index]);
+    object_unref(channel);
+}
+
+static void *gvm_router_listen(void *arg)
+{
+    MachineState *ms = MACHINE(qdev_get_machine());
+    int node_index = ms->local_cpu_start_index / ms->local_cpus;
+    g_autoptr(SocketAddress) addr = gvm_router_get_address(node_index);
+    QIOChannelSocket *lioc;
+    Error *local_err = NULL;
+
+    if (!addr) {
+        return NULL;
+    }
+    info_report("GVM: node %d listening on TCP socket %s:%s", node_index,
+                addr->u.inet.host, addr->u.inet.port);
+    lioc = qio_channel_socket_new();
+    qio_channel_set_name(QIO_CHANNEL(lioc), "io-router-listener-channel");
+
+    if (qio_channel_socket_listen_sync(lioc, addr, 1, &local_err) < 0) {
+        error_report_err(local_err);
+        object_unref(OBJECT(lioc));
+        g_clear_pointer(&addr, qapi_free_SocketAddress);
+        exit(1);
+    }
+
+    router_listener = lioc;
+    router_watch_id = qio_channel_add_watch(
+        QIO_CHANNEL(lioc), G_IO_IN, io_router_accept_connection,
+        object_ref(lioc), (GDestroyNotify)object_unref);
+
+    return NULL;
+}
+
+static void gvm_router_connect_peers(void)
+{
+    MachineState *ms = MACHINE(qdev_get_machine());
+    int node_index = ms->local_cpu_start_index / ms->local_cpus;
+
+    for (int i = 0; i < ms->qemu_nums; i++) {
+        if (i != node_index) {
+            gvm_router_connect_peer(i);
+        }
+    }
+}
+
+static void router_shutdown_channel(QIOChannel *channel)
+{
+    QIOChannelSocket *socket = QIO_CHANNEL_SOCKET(channel);
+
+    /* ENOTCONN is expected if the peer has already disconnected. */
+    if (socket->fd >= 0 && shutdown(socket->fd, SHUT_RDWR) < 0 &&
+        errno != ENOTCONN) {
+        error_report("I/O router shutdown failed: %s", strerror(errno));
+    }
+}
+
+void gvm_router_stop(void)
+{
+    GSList *entry;
+    bool had_bql;
+    uint32_t i;
+
+    if (!gvm_enabled() || qatomic_xchg(&router_stopping, true)) {
+        return;
+    }
+
+    if (router_watch_id) {
+        g_source_remove(router_watch_id);
+        router_watch_id = 0;
+    }
+    if (router_listener) {
+        qio_channel_close(QIO_CHANNEL(router_listener), NULL);
+        g_clear_pointer(&router_listener, object_unref);
+    }
+
+    for (i = 0; req_files && i < router_hosts_num; i++) {
+        if (req_files[i]) {
+            qemu_file_set_error(req_files[i], -EIO);
+            qemu_file_set_error(rsp_files[i], -EIO);
+            router_shutdown_channel(qemu_file_get_ioc(req_files[i]));
+        }
+    }
+    for (entry = router_connections; entry; entry = entry->next) {
+        GvmRouterConnection *connection = entry->data;
+
+        router_shutdown_channel(connection->io.channel);
+    }
+
+    /* Release the BQL before joining workers that may need it. */
+    had_bql = bql_locked();
+    if (had_bql) {
+        bql_unlock();
+    }
+    for (entry = router_connections; entry; entry = entry->next) {
+        GvmRouterConnection *connection = entry->data;
+
+        qemu_thread_join(&connection->thread);
+    }
+    if (had_bql) {
+        bql_lock();
+    }
+
+    for (entry = router_connections; entry; entry = entry->next) {
+        GvmRouterConnection *connection = entry->data;
+
+        qemu_file_set_error(connection->io.req_file, -EIO);
+        qemu_file_set_error(connection->io.rsp_file, -EIO);
+        qemu_fclose(connection->io.req_file);
+        qemu_fclose(connection->io.rsp_file);
+        object_unref(connection->io.channel);
+        g_free(connection);
+    }
+    g_clear_pointer(&router_connections, g_slist_free);
+    for (i = 0; req_files && i < router_hosts_num; i++) {
+        if (req_files[i]) {
+            qemu_fclose(req_files[i]);
+            qemu_fclose(rsp_files[i]);
+        }
+    }
+    for (i = 0; i < router_hosts_num; i++) {
+        g_free(router_hosts[i]);
+    }
+    g_clear_pointer(&req_files, g_free);
+    g_clear_pointer(&rsp_files, g_free);
+    g_clear_pointer(&router_hosts, g_free);
+    router_hosts_num = 0;
+}
+
+void gvm_router_start(void)
+{
+    QemuThread listener_thread;
+
+    MachineState *ms = MACHINE(qdev_get_machine());
+    if (!gvm_enabled()) {
+        return;
+    }
+    qemu_mutex_init(&gvm_router_io_mutex);
+    if (router_parse_iplist(ms->cluster_iplist) < 0) {
+        error_report("Invalid GVM peer list");
+        exit(EXIT_FAILURE);
+    }
+
+    if (router_hosts_num != ms->qemu_nums) {
+        error_report("invalid number of cluster iplist");
+        exit(1);
+    }
+
+    req_files = g_new0(QEMUFile *, ms->qemu_nums);
+    rsp_files = g_new0(QEMUFile *, ms->qemu_nums);
+
+    qemu_thread_create(&listener_thread, "io-router-listener",
+                       gvm_router_listen, NULL, QEMU_THREAD_JOINABLE);
+    qemu_thread_join(&listener_thread);
+
+    gvm_router_connect_peers();
+    qatomic_set(&router_ready, true);
+}
+
+void gvm_router_forward_pio(uint16_t port, MemTxAttrs attrs, void *data,
+                            int direction, int size, uint32_t count,
+                            bool broadcast)
+{
+    QEMUFile *io_connect_file;
+    QEMUFile *io_connect_return_file;
+    MachineState *ms = current_machine;
+
+    /* Only mirror BSP PCI configuration and VAPIC writes to the AP. */
+    if (broadcast && port != 0xcf8 && port != 0xcfc &&
+        port != 0xcfe && port != 0x7e) {
+        return;
+    }
+
+    qemu_mutex_lock(&gvm_router_io_mutex);
+    if (broadcast) {
+        int i;
+        for (i = 0; i < ms->qemu_nums; i++) {
+            io_connect_file = req_files[i];
+            io_connect_return_file = rsp_files[i];
+
+            if (io_connect_file && io_connect_return_file) {
+                qemu_put_be16(io_connect_file, GVM_ROUTER_PIO);
+                qemu_put_sbe32(io_connect_file, GVM_ROUTER_CPU_INDEX_ANY);
+                qemu_put_be16(io_connect_file, port);
+                qemu_put_buffer(io_connect_file, (uint8_t *)&attrs,
+                                sizeof(attrs));
+                qemu_put_sbe32(io_connect_file, direction);
+                qemu_put_sbe32(io_connect_file, size);
+                qemu_put_be32(io_connect_file, count);
+                qemu_put_buffer(io_connect_file, data, count * size);
+
+                qemu_fflush(io_connect_file);
+
+                if (direction == KVM_EXIT_IO_IN) {
+                    qemu_get_buffer(io_connect_return_file, data, count * size);
+                }
+            }
+        }
+    } else {
+        io_connect_file = req_files[0];
+        io_connect_return_file = rsp_files[0];
+
+        qemu_put_be16(io_connect_file, GVM_ROUTER_PIO);
+        qemu_put_sbe32(io_connect_file, current_cpu->cpu_index);
+        qemu_put_be16(io_connect_file, port);
+        qemu_put_buffer(io_connect_file, (uint8_t *)&attrs, sizeof(attrs));
+        qemu_put_sbe32(io_connect_file, direction);
+        qemu_put_sbe32(io_connect_file, size);
+        qemu_put_be32(io_connect_file, count);
+        qemu_put_buffer(io_connect_file, data, count * size);
+
+        qemu_fflush(io_connect_file);
+
+        if (direction == KVM_EXIT_IO_IN) {
+            qemu_get_buffer(io_connect_return_file, data, count * size);
+        }
+    }
+
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+/* The BSP owns the devices and services MMIO requests from the AP. */
+void gvm_router_forward_mmio(hwaddr addr, MemTxAttrs attrs, uint8_t *data,
+                             int len, bool is_write)
+{
+    qemu_mutex_lock(&gvm_router_io_mutex);
+
+    QEMUFile *io_connect_file = req_files[0];
+    QEMUFile *io_connect_return_file = rsp_files[0];
+
+    qemu_put_be16(io_connect_file, GVM_ROUTER_MMIO);
+    qemu_put_sbe32(io_connect_file, current_cpu->cpu_index);
+    qemu_put_be64(io_connect_file, addr);
+    qemu_put_buffer(io_connect_file, (uint8_t *)&attrs, sizeof(attrs));
+    qemu_put_sbe32(io_connect_file, len);
+    if (is_write) {
+        qemu_put_sbe32(io_connect_file, 1);
+    } else {
+        qemu_put_sbe32(io_connect_file, 0);
+    }
+    qemu_put_buffer(io_connect_file, data, len);
+
+    qemu_fflush(io_connect_file);
+
+    if (!is_write) {
+        qemu_get_buffer(io_connect_return_file, data, len);
+    }
+
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+void gvm_router_forward_coalesced_io(struct kvm_coalesced_mmio *ent)
+{
+    if (ent->pio == 1) {
+        gvm_router_forward_pio(ent->phys_addr, MEMTXATTRS_UNSPECIFIED,
+                               ent->data, KVM_EXIT_IO_OUT, ent->len, 1, false);
+    } else {
+        gvm_router_forward_mmio(ent->phys_addr, MEMTXATTRS_UNSPECIFIED,
+                                ent->data, ent->len, true);
+    }
+}
+
+static void gvm_router_forward_startup(int cpu_index, uint32_t val,
+                                       uint32_t val2, uint32_t dest_id)
+{
+    qemu_mutex_lock(&gvm_router_io_mutex);
+    MachineState *ms = MACHINE(qdev_get_machine());
+    QEMUFile *io_connect_file;
+
+    for (int i = 0; i < ms->qemu_nums; i++) {
+        if (i == (cpu_index / ms->local_cpus)) {
+            continue;
+        }
+        io_connect_file = req_files[i];
+        if (io_connect_file) {
+            qemu_put_be16(io_connect_file, GVM_ROUTER_SIPI);
+            qemu_put_sbe32(io_connect_file, cpu_index);
+            qemu_put_be32(io_connect_file, val);
+            qemu_put_be32(io_connect_file, val2);
+            qemu_put_be32(io_connect_file, dest_id);
+            qemu_fflush(io_connect_file);
+        }
+    }
+
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+static void gvm_router_forward_x2apic(int cpu_index, uint64_t data)
+{
+    qemu_mutex_lock(&gvm_router_io_mutex);
+    MachineState *ms = MACHINE(qdev_get_machine());
+    QEMUFile *io_connect_file;
+
+    for (int i = 0; i < ms->qemu_nums; i++) {
+        if (i == (cpu_index / ms->local_cpus)) {
+            continue;
+        }
+        io_connect_file = req_files[i];
+        if (io_connect_file) {
+            qemu_put_be16(io_connect_file, GVM_ROUTER_X2APIC);
+            qemu_put_sbe32(io_connect_file, cpu_index);
+            qemu_put_be64(io_connect_file, data);
+            qemu_fflush(io_connect_file);
+        }
+    }
+
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+static void gvm_router_forward_apic_base(int cpu_index, bool host,
+                                         uint32_t index, uint64_t data)
+{
+    qemu_mutex_lock(&gvm_router_io_mutex);
+    MachineState *ms = MACHINE(qdev_get_machine());
+    QEMUFile *io_connect_file;
+
+    for (int i = 0; i < ms->qemu_nums; i++) {
+        if (i == (cpu_index / ms->local_cpus)) {
+            continue;
+        }
+        io_connect_file = req_files[i];
+        if (io_connect_file) {
+            qemu_put_be16(io_connect_file, GVM_ROUTER_APIC_BASE);
+            qemu_put_sbe32(io_connect_file, cpu_index);
+            qemu_put_sbe32(io_connect_file, (int)host);
+            qemu_put_be32(io_connect_file, index);
+            qemu_put_be64(io_connect_file, data);
+            qemu_fflush(io_connect_file);
+        }
+    }
+
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+void gvm_router_forward_ioapic_irq(int irq, int level)
+{
+    qemu_mutex_lock(&gvm_router_io_mutex);
+    /* Backend cleanup may raise IRQs after the router stops. */
+    if (qatomic_read(&router_stopping)) {
+        qemu_mutex_unlock(&gvm_router_io_mutex);
+        return;
+    }
+    QEMUFile *io_connect_file;
+    MachineState *ms = MACHINE(qdev_get_machine());
+    for (int i = 1; i < ms->qemu_nums; i++) {
+        io_connect_file = req_files[i];
+        if (io_connect_file) {
+            qemu_put_be16(io_connect_file, GVM_ROUTER_IOAPIC_INI);
+            qemu_put_sbe32(io_connect_file, GVM_ROUTER_CPU_INDEX_ANY);
+            qemu_put_sbe32(io_connect_file, irq);
+            qemu_put_sbe32(io_connect_file, level);
+            qemu_fflush(io_connect_file);
+        }
+    }
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+void gvm_router_forward_irq_routes(struct kvm_irq_routing *routing)
+{
+    qemu_mutex_lock(&gvm_router_io_mutex);
+    QEMUFile *io_connect_file = req_files[1];
+
+    qemu_put_be16(io_connect_file, GVM_ROUTER_INI_ROUTER);
+    qemu_put_sbe32(io_connect_file, GVM_ROUTER_CPU_INDEX_ANY);
+    qemu_put_be32(io_connect_file, routing->nr);
+    qemu_put_be32(io_connect_file, routing->flags);
+
+    for (int i = 0; i < routing->nr; i++) {
+        struct kvm_irq_routing_entry *entry = &(routing->entries[i]);
+
+        qemu_put_be32(io_connect_file, entry->gsi);
+        qemu_put_be32(io_connect_file, entry->type);
+        qemu_put_be32(io_connect_file, entry->flags);
+        qemu_put_be32(io_connect_file, entry->pad);
+
+        switch (entry->type) {
+        case KVM_IRQ_ROUTING_IRQCHIP: {
+            struct kvm_irq_routing_irqchip *irq = &(entry->u.irqchip);
+            qemu_put_be32(io_connect_file, irq->irqchip);
+            qemu_put_be32(io_connect_file, irq->pin);
+            break;
+        }
+        case KVM_IRQ_ROUTING_MSI: {
+            struct kvm_irq_routing_msi *msi = &(entry->u.msi);
+            qemu_put_be32(io_connect_file, msi->address_lo);
+            qemu_put_be32(io_connect_file, msi->address_hi);
+            qemu_put_be32(io_connect_file, msi->data);
+            qemu_put_be32(io_connect_file, msi->pad);
+            break;
+        }
+        default:
+            error_report("GVM: unsupported IRQ routing type %d", entry->type);
+            break;
+        }
+    }
+
+    qemu_fflush(io_connect_file);
+    io_connect_file = rsp_files[1];
+    if (qemu_get_be32(io_connect_file) != GVM_ROUTER_IRQ_ROUTES_ACK) {
+        error_report("GVM IRQ route acknowledgement failed");
+    }
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+void gvm_router_forward_eoi(int isrv)
+{
+    qemu_mutex_lock(&gvm_router_io_mutex);
+    QEMUFile *io_connect_file = req_files[0];
+
+    qemu_put_be16(io_connect_file, GVM_ROUTER_IOAPIC);
+    qemu_put_sbe32(io_connect_file, GVM_ROUTER_CPU_INDEX_ANY);
+    qemu_put_sbe32(io_connect_file, isrv);
+    qemu_fflush(io_connect_file);
+
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+void gvm_router_forward_shutdown(void)
+{
+    qemu_mutex_lock(&gvm_router_io_mutex);
+    QEMUFile *io_connect_file;
+
+    MachineState *ms = MACHINE(qdev_get_machine());
+
+    int i;
+    for (i = 0; i < ms->qemu_nums; i++) {
+        io_connect_file = req_files[i];
+        if (io_connect_file) {
+            qemu_put_be16(io_connect_file, GVM_ROUTER_SHUTDOWN);
+            qemu_put_sbe32(io_connect_file, GVM_ROUTER_CPU_INDEX_ANY);
+            qemu_fflush(io_connect_file);
+        }
+    }
+
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+void gvm_router_forward_reset(void)
+{
+    qemu_mutex_lock(&gvm_router_io_mutex);
+    QEMUFile *io_connect_file;
+
+    MachineState *ms = MACHINE(qdev_get_machine());
+
+    int i;
+    for (i = 0; i < ms->qemu_nums; i++) {
+        io_connect_file = req_files[i];
+        if (io_connect_file) {
+            qemu_put_be16(io_connect_file, GVM_ROUTER_RESET);
+            qemu_put_sbe32(io_connect_file, GVM_ROUTER_CPU_INDEX_ANY);
+            qemu_fflush(io_connect_file);
+        }
+    }
+
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+void gvm_router_fetch_kvmclock(uint64_t *kvmclock)
+{
+    qemu_mutex_lock(&gvm_router_io_mutex);
+
+    QEMUFile *io_connect_file = req_files[0];
+    QEMUFile *io_connect_return_file = rsp_files[0];
+
+    qemu_put_be16(io_connect_file, GVM_ROUTER_KVMCLOCK);
+    qemu_put_sbe32(io_connect_file, GVM_ROUTER_CPU_INDEX_ANY);
+    qemu_fflush(io_connect_file);
+
+    *kvmclock = qemu_get_be64(io_connect_return_file);
+    qemu_mutex_unlock(&gvm_router_io_mutex);
+}
+
+int gvm_router_handle_irq(struct kvm_run *run)
+{
+    int cpu, ret;
+
+    if (run->exit_reason == KVM_EXIT_DSM_APIC_BASE) {
+        gvm_router_forward_apic_base(run->x2msr_base.id,
+                                     run->x2msr_base.host,
+                                     run->x2msr_base.index,
+                                     run->x2msr_base.data);
+        return 0;
+    }
+
+    /* KVM defers local IPI delivery, so inject locally before forwarding. */
+    cpu = run->dsm_irq_forward.vcpu_id;
+    switch (run->dsm_irq_forward.type) {
+    case KVM_DSM_IRQ_FORWARD_XAPIC_ICR:
+        ret = gvm_kvm_inject_ipi(cpu, run->dsm_irq_forward.val,
+                                 run->dsm_irq_forward.val2,
+                                 run->dsm_irq_forward.dest_id);
+        if (ret >= 0) {
+            gvm_router_forward_startup(cpu, run->dsm_irq_forward.val,
+                                       run->dsm_irq_forward.val2,
+                                       run->dsm_irq_forward.dest_id);
+        }
+        break;
+    case KVM_DSM_IRQ_FORWARD_X2APIC_ICR:
+        ret = gvm_kvm_inject_x2apic(cpu, run->dsm_irq_forward.data);
+        if (ret >= 0) {
+            gvm_router_forward_x2apic(cpu, run->dsm_irq_forward.data);
+        }
+        break;
+    default:
+        error_report("Unknown DSM IRQ type %u", run->dsm_irq_forward.type);
+        return -EINVAL;
+    }
+    if (ret < 0) {
+        error_report("DSM IRQ injection failed: %s", strerror(-ret));
+    }
+    return ret;
+}
diff --git a/gvm-router.h b/gvm-router.h
new file mode 100644
index 0000000000..497083986a
--- /dev/null
+++ b/gvm-router.h
@@ -0,0 +1,38 @@
+/*
+ * GiantVM I/O and interrupt routing.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#ifndef GVM_ROUTER_H
+#define GVM_ROUTER_H
+
+#include "exec/hwaddr.h"
+#include "exec/memattrs.h"
+
+struct kvm_coalesced_mmio;
+struct kvm_irq_routing;
+struct kvm_run;
+
+int gvm_kvm_enable_irq_forwarding(void);
+int gvm_router_handle_irq(struct kvm_run *run);
+void gvm_router_forward_eoi(int vector);
+
+void gvm_router_start(void);
+void gvm_router_stop(void);
+bool gvm_router_is_ready(void);
+
+void gvm_router_forward_mmio(hwaddr addr, MemTxAttrs attrs, uint8_t *data,
+                             int len, bool is_write);
+void gvm_router_forward_pio(uint16_t port, MemTxAttrs attrs, void *data,
+                            int direction, int size, uint32_t count,
+                            bool broadcast);
+void gvm_router_forward_coalesced_io(struct kvm_coalesced_mmio *ent);
+
+void gvm_router_forward_ioapic_irq(int irq, int level);
+void gvm_router_forward_irq_routes(struct kvm_irq_routing *routing);
+
+void gvm_router_forward_shutdown(void);
+void gvm_router_forward_reset(void);
+void gvm_router_fetch_kvmclock(uint64_t *clock);
+
+#endif /* GVM_ROUTER_H */
diff --git a/hw/i386/kvm/clock.c b/hw/i386/kvm/clock.c
index d3e2301311..1aa8d7a02a 100644
--- a/hw/i386/kvm/clock.c
+++ b/hw/i386/kvm/clock.c
@@ -26,6 +26,10 @@
 #include "hw/i386/kvm/clock.h"
 #include "exec/cpu-common.h"
 #include "qapi/error.h"
+#ifdef CONFIG_GVM
+#include "gvm-router.h"
+#include "system/gvm.h"
+#endif
 
 #include <linux/kvm.h>
 #include "qom/object.h"
@@ -190,6 +194,28 @@ static void kvmclock_vm_state_change(void *opaque, bool running,
         s->clock_valid = false;
 
         data.clock = s->clock;
+
+#ifdef CONFIG_GVM
+        /*
+         * Use the BSP's KVM clock as the reference and approximate
+         * the one-way delay as half the round-trip time.
+         */
+        if (gvm_is_ap()) {
+            struct timespec begin_ts, end_ts;
+            uint64_t bsp_clock = 0;
+            uint64_t rtt;
+
+            clock_gettime(CLOCK_MONOTONIC, &begin_ts);
+            gvm_router_fetch_kvmclock(&bsp_clock);
+            clock_gettime(CLOCK_MONOTONIC, &end_ts);
+            rtt = (end_ts.tv_sec - begin_ts.tv_sec) * 1000000000ULL +
+                  end_ts.tv_nsec - begin_ts.tv_nsec;
+            bsp_clock += rtt / 2;
+            s->clock = bsp_clock;
+            data.clock = bsp_clock;
+        }
+#endif
+
         ret = kvm_vm_ioctl(kvm_state, KVM_SET_CLOCK, &data);
         if (ret < 0) {
             fprintf(stderr, "KVM_SET_CLOCK failed: %s\n", strerror(-ret));
diff --git a/hw/i386/vapic.c b/hw/i386/vapic.c
index 5c3911cf9c..64769d3739 100644
--- a/hw/i386/vapic.c
+++ b/hw/i386/vapic.c
@@ -14,6 +14,9 @@
 #include "exec/target_page.h"
 #include "system/system.h"
 #include "system/cpus.h"
+#ifdef CONFIG_GVM
+#include "system/gvm.h"
+#endif
 #include "system/hw_accel.h"
 #include "system/kvm.h"
 #include "system/whpx.h"
@@ -669,7 +672,21 @@ static void vapic_write(void *opaque, hwaddr addr, uint64_t data,
         return;
     }
 
+#ifdef CONFIG_GVM
+    if (gvm_cpu_is_local(current_cpu->cpu_index)) {
+        cpu_synchronize_state(current_cpu);
+    } else {
+        CPUState *cs;
+
+        CPU_FOREACH(cs) {
+            if (gvm_cpu_is_local(cs->cpu_index)) {
+                cpu_synchronize_state(cs);
+            }
+        }
+    }
+#else
     cpu_synchronize_state(current_cpu);
+#endif
     cpu = X86_CPU(current_cpu);
     env = &cpu->env;
 
diff --git a/hw/intc/ioapic.c b/hw/intc/ioapic.c
index e171cf8432..09d8f32f30 100644
--- a/hw/intc/ioapic.c
+++ b/hw/intc/ioapic.c
@@ -37,6 +37,10 @@
 #include "hw/i386/x86-iommu.h"
 #include "trace.h"
 
+#ifdef CONFIG_GVM
+#include "gvm-router.h"
+#include "system/gvm.h"
+#endif
 
 #if defined(CONFIG_KVM) || defined(CONFIG_MSHV)
 #define ACCEL_GSI_IRQFD_POSSIBLE
@@ -133,6 +137,14 @@ static void ioapic_service(IOAPICCommonState *s)
                     } else {
                         kvm_set_irq(kvm_state, i, 1);
                     }
+#ifdef CONFIG_GVM
+                    if (gvm_is_bsp() && gvm_router_is_ready()) {
+                        gvm_router_forward_ioapic_irq(i, 1);
+                        if (info.trig_mode == IOAPIC_TRIGGER_EDGE) {
+                            gvm_router_forward_ioapic_irq(i, 0);
+                        }
+                    }
+#endif
                     continue;
                 }
 #endif
diff --git a/include/system/gvm.h b/include/system/gvm.h
index a58c63296a..796e275c59 100644
--- a/include/system/gvm.h
+++ b/include/system/gvm.h
@@ -30,4 +30,14 @@ static inline bool gvm_cpu_is_local(int index)
             index < ms->local_cpu_start_index + ms->local_cpus);
 }
 
+static inline bool gvm_is_bsp(void)
+{
+    return gvm_enabled() && current_machine->local_cpu_start_index == 0;
+}
+
+static inline bool gvm_is_ap(void)
+{
+    return gvm_enabled() && current_machine->local_cpu_start_index != 0;
+}
+
 #endif /* SYSTEM_GVM_H */
diff --git a/meson.build b/meson.build
index 1f3b9eeafc..a7824354c6 100644
--- a/meson.build
+++ b/meson.build
@@ -3752,6 +3752,7 @@ specific_fuzz_ss = ss.source_set()
 specific_ss = ss.source_set()
 if get_option('gvm')
   system_ss.add(files('system/gvm.c'))
+  specific_ss.add(when: 'CONFIG_KVM', if_true: files('gvm-router.c'))
 endif
 rust_devices_ss = ss.source_set()
 stub_ss = ss.source_set()
diff --git a/system/runstate.c b/system/runstate.c
index 56bfc5b07d..baacee76b6 100644
--- a/system/runstate.c
+++ b/system/runstate.c
@@ -66,6 +66,11 @@
 #include "ui/console.h"
 
 #include "trace.h"
+#ifdef CONFIG_GVM
+#include "system/kvm.h"
+#include "gvm-router.h"
+#include "system/gvm.h"
+#endif
 
 static NotifierList exit_notifiers =
     NOTIFIER_LIST_INITIALIZER(exit_notifiers);
@@ -878,6 +883,12 @@ void qemu_system_reset_request(ShutdownCause reason)
     } else {
         reset_requested = reason;
     }
+#ifdef CONFIG_GVM
+    gvm_wake_remote_cpus();
+    if (gvm_is_bsp()) {
+        gvm_router_forward_reset();
+    }
+#endif
     cpu_stop_current();
     qemu_notify_event();
 }
@@ -977,6 +988,12 @@ void qemu_system_shutdown_request(ShutdownCause reason)
     if (reason == SHUTDOWN_CAUSE_HOST_QMP_QUIT) {
         force_shutdown = true;
     }
+#ifdef CONFIG_GVM
+    gvm_wake_remote_cpus();
+    if (gvm_is_bsp()) {
+        gvm_router_forward_shutdown();
+    }
+#endif
     qemu_notify_event();
 }
 
@@ -1029,6 +1046,16 @@ static bool main_loop_should_exit(int *status)
     request = qemu_shutdown_requested();
     if (request) {
         qemu_kill_report();
+#ifdef CONFIG_GVM
+        if (gvm_enabled() && request == SHUTDOWN_CAUSE_HOST_SIGNAL) {
+            /* Signal handlers cannot take the router or remote-CPU locks. */
+            shutdown_requested = request;
+            gvm_wake_remote_cpus();
+            if (gvm_is_bsp()) {
+                gvm_router_forward_shutdown();
+            }
+        }
+#endif
         qemu_system_shutdown(request);
         if (shutdown_action == SHUTDOWN_ACTION_PAUSE) {
             vm_stop(RUN_STATE_SHUTDOWN);
@@ -1158,6 +1185,11 @@ void qemu_cleanup(int status)
     vm_shutdown();
     replay_finish();
 
+#ifdef CONFIG_GVM
+    /* Join router workers before device and memory teardown. */
+    gvm_router_stop();
+#endif
+
     /*
      * We must cancel all block jobs while the block layer is drained,
      * or cancelling will be affected by throttling and thus may block
@@ -1179,5 +1211,11 @@ void qemu_cleanup(int status)
     qemu_chr_cleanup();
     qemu_display_cleanup();
     user_creatable_cleanup();
+#ifdef CONFIG_GVM
+    /* Device/backend cleanup can still inject IRQs or update KVM mappings. */
+    if (kvm_enabled() && gvm_enabled()) {
+        kvm_close();
+    }
+#endif
     /* TODO: unref root container, check all devices are ok */
 }
diff --git a/system/vl.c b/system/vl.c
index 68bce49660..0b62efd461 100644
--- a/system/vl.c
+++ b/system/vl.c
@@ -146,6 +146,7 @@
 #include "memory-internal.h"
 #ifdef CONFIG_GVM
 #include "system/gvm.h"
+#include "gvm-router.h"
 #endif
 
 #define MAX_VIRTIO_CONSOLES 1
@@ -2850,6 +2851,10 @@ void qmp_x_exit_preconfig(Error **errp)
         replay_vmstate_init();
     }
 
+#ifdef CONFIG_GVM
+    gvm_router_start();
+#endif
+
     if (incoming) {
         Error *local_err = NULL;
         if (strcmp(incoming, "defer") != 0) {
diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 302621f30a..a3c2c56bf1 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -13,6 +13,10 @@
  */
 
 #include "qemu/osdep.h"
+#ifdef CONFIG_GVM
+#include "system/gvm.h"
+#include "gvm-router.h"
+#endif
 #include "qapi/qapi-events-run-state.h"
 #include "qapi/qapi-type-infos-common.h"
 #include "qapi/qapi-type-infos-run-state.h"
@@ -3634,6 +3638,14 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
         }
     }
 
+#ifdef CONFIG_GVM
+    if (gvm_enabled()) {
+        ret = gvm_kvm_enable_irq_forwarding();
+        if (ret < 0) {
+            return ret;
+        }
+    }
+#endif
     first = false;
     return 0;
 }
@@ -6608,8 +6620,22 @@ int kvm_arch_handle_exit(CPUState *cs, struct kvm_run *run)
     case KVM_EXIT_HYPERV:
         ret = kvm_hv_handle_exit(cpu, &run->hyperv);
         break;
+#ifdef CONFIG_GVM
+    case KVM_EXIT_DSM_IRQ_FORWARD:
+    case KVM_EXIT_DSM_APIC_BASE:
+        if (!gvm_enabled()) {
+            error_report("Unexpected DSM IRQ forwarding exit");
+            return -EINVAL;
+        }
+        return gvm_router_handle_irq(run);
+#endif
     case KVM_EXIT_IOAPIC_EOI:
         ioapic_eoi_broadcast(run->eoi.vector);
+#ifdef CONFIG_GVM
+        if (gvm_is_ap()) {
+            gvm_router_forward_eoi(run->eoi.vector);
+        }
+#endif
         ret = 0;
         break;
     case KVM_EXIT_X86_BUS_LOCK:
-- 
2.43.0


