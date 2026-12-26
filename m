Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2652B606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=uqBsLmRT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTsv-0000xm-N0; Sat, 26 Dec 2026 10:40:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTst-0000vn-Cg; Sat, 26 Dec 2026 10:40:39 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTsr-0001Ci-CJ; Sat, 26 Dec 2026 10:40:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=xJRAPwmNOCLJ05pptPKghzBDH2IeShCD2Y9X4+85SOI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=uqBsLmRTrD1eSZ+xsrL8aEdalpKBiH1gKdr1GG6Z3IlA6OrxodkenigiEYNrH0pll
 rtJvSK5fho/Rg4spRtRZadWhleUVYYx416nEMV479lxA2od8kgyYWUxCPAJ0qZcBRs
 nqrYccPdwoRh6ofx/EDpR50SE+dBQBwGvHTFn7dCu9ADVIZLoazNRgpfjcjzACuW4Y
 ydf+/BCSZ8Gh6sg6Ocm4GfhctNE4WmSYGW7UHgIQdvSu2Yg67EC+trv+TcODIIy617
 FBcirbs3FZLhNlPC3HtNyrabhNtxwhfFysh69puaYwwtFbqXKcnJyYVAADZy9caYed
 BzAA22SjHqM9A==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id B220C1F6407;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id AFA304802E5;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 2CE19107B2F; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Thomas Huth <thuth@redhat.com>, Michael S. Tsirkin <mst@redhat.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 64/92] util/qemu-timer: Add optional reentrancy guard
 to the timer API
Date: Sat, 26 Dec 2026 18:37:50 +0300
Message-ID: <20261226153825.1140725-12-mjt@tls.msk.ru>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Maydell <peter.maydell@linaro.org>

It's common for devices that use QEMU timers to do things in their
timer callbacks that may either directly be a DMA operation, or to
call out to other device models (e.g.  by setting an interrupt) that
might indirectly trigger a DMA operation.  If the guest can arrange
for that DMA operation to be to an address which is in the device's
own memory-mapped registers, the device code will be re-entered in a
way it doesn't expect.

Our mechanism for avoiding that is the MemReentrancyGuard.  We
automatically set that when calling into a device's memory operation
read and write functions, and if the device directly uses the QEMUBH
API they can ask for the BH callbacks to be guarded (via e.g.
aio_bh_new_guarded() or qemu_bh_new_guarded()), but for a timer
callback the device has to manually enable its guard.  We did that
for the USB XHCI device in commit f91b0544fe1f ("hw/usb/hcd-xhci: Set
reentrancy guard in timer functions").

To make it less awkward for devices to enable a reentrancy guard for
their timer callbacks, add support for the guard to the QEMU timer
API, in the same way that we did for the BH API in commit 9c86c97f12
("async: Add an optional reentrancy guard to the BH API").

In this commit, we add the MemReentrancyGuard pointer to the QEMU
timer struct, and if it is set we engage it across the callback.
This will do nothing yet because we don't expose any API changes to
allow it to be set up when the timer is initialized.

Note that it is OK to write to reentrancy_guard->engaged_in_io even
after the callback has returned and potentially might have e.g.
deleted a timer, because we are going to require that the guard
structure itself remains valid.  The expected guard is the one in the
DeviceState struct, and devices shouldn't be deleting themselves in
timer callbacks, so this should be OK.  (It's also an implicit
requirement for other uses of the reentrancy guard mechanism.)

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Thomas Huth <thuth@redhat.com>
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Message-id: 20261215190627.3850482-3-peter.maydell@linaro.org
Message-id: 20261204131946.2175006-3-peter.maydell@linaro.org
(cherry picked from commit 8b425d56c8194afc2a72fdd2024b379a6a1f306f)
(Mjt: fix include in qemu/timer.h for 10.0.x)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

fx

diff --git a/include/qemu/timer.h b/include/qemu/timer.h
index abd2204f3be..044736da83f 100644
--- a/include/qemu/timer.h
+++ b/include/qemu/timer.h
@@ -4,6 +4,7 @@
 #include "qemu/bitops.h"
 #include "qemu/notify.h"
 #include "qemu/host-utils.h"
+#include "hw/qdev-core.h" /* for MemReentrancyGuard in 10.0.x */
 
 #define NANOSECONDS_PER_SECOND 1000000000LL
 
@@ -87,6 +88,7 @@ struct QEMUTimer {
     QEMUTimerCB *cb;
     void *opaque;
     QEMUTimer *next;
+    MemReentrancyGuard *reentrancy_guard;
     int attributes;
     int scale;
 };
diff --git a/util/qemu-timer.c b/util/qemu-timer.c
index 4ed084c9f25..8f99af9cf4e 100644
--- a/util/qemu-timer.c
+++ b/util/qemu-timer.c
@@ -30,6 +30,7 @@
 #include "system/replay.h"
 #include "system/cpus.h"
 #include "hw/core/cpu.h"
+#include "trace.h"
 
 #ifdef CONFIG_POSIX
 #include <pthread.h>
@@ -361,6 +362,7 @@ void timer_init_full(QEMUTimer *ts,
     ts->scale = scale;
     ts->attributes = attributes;
     ts->expire_time = -1;
+    ts->reentrancy_guard = NULL;
 }
 
 void timer_deinit(QEMUTimer *ts)
@@ -387,11 +389,33 @@ static void timer_del_locked(QEMUTimerList *timer_list, QEMUTimer *ts)
     }
 }
 
+static void timer_run_callback(QEMUTimerCB *cb, void *opaque,
+                               MemReentrancyGuard *reentrancy_guard)
+{
+    /* Run the timer cb, optionally with a reentrancy guard engaged. */
+    bool last_engaged_in_io = false;
+
+    if (reentrancy_guard) {
+        last_engaged_in_io = reentrancy_guard->engaged_in_io;
+        if (last_engaged_in_io) {
+            trace_reentrant_timer(cb, opaque);
+        }
+
+        reentrancy_guard->engaged_in_io = true;
+    }
+
+    cb(opaque);
+
+    if (reentrancy_guard) {
+        reentrancy_guard->engaged_in_io = last_engaged_in_io;
+    }
+}
+
 static void timer_fire(CPUState *cpu, run_on_cpu_data data)
 {
     QEMUTimer *t = data.host_ptr;
 
-    t->cb(t->opaque);
+    timer_run_callback(t->cb, t->opaque, t->reentrancy_guard);
 }
 
 static bool timer_mod_ns_locked(QEMUTimerList *timer_list,
@@ -562,6 +586,8 @@ bool timerlist_run_timers(QEMUTimerList *timer_list)
     current_time = qemu_clock_get_ns(timer_list->clock->type);
     qemu_mutex_lock(&timer_list->active_timers_lock);
     while ((ts = timer_list->active_timers)) {
+        MemReentrancyGuard *reentrancy_guard;
+
         if (!timer_expired_ns(ts, current_time)) {
             /* No expired timers left.  The checkpoint can be skipped
              * if no timers fired or they were all external.
@@ -586,10 +612,11 @@ bool timerlist_run_timers(QEMUTimerList *timer_list)
         ts->expire_time = -1;
         cb = ts->cb;
         opaque = ts->opaque;
+        reentrancy_guard = ts->reentrancy_guard;
 
         /* run the callback (the timer list can be modified) */
         qemu_mutex_unlock(&timer_list->active_timers_lock);
-        cb(opaque);
+        timer_run_callback(cb, opaque, reentrancy_guard);
         qemu_mutex_lock(&timer_list->active_timers_lock);
 
         progress = true;
diff --git a/util/trace-events b/util/trace-events
index bd8f25fb592..b7fe32c731f 100644
--- a/util/trace-events
+++ b/util/trace-events
@@ -81,6 +81,9 @@ qemu_mutex_lock(void *mutex, const char *file, const int line) "waiting on mutex
 qemu_mutex_locked(void *mutex, const char *file, const int line) "taken mutex %p (%s:%d)"
 qemu_mutex_unlock(void *mutex, const char *file, const int line) "released mutex %p (%s:%d)"
 
+# qemu-timer.c
+reentrant_timer(void *cb, void *opaque) "timer callback %p opaque %p"
+
 # vfio-helpers.c
 qemu_vfio_dma_reset_temporary(void *s) "s %p"
 qemu_vfio_ram_block_added(void *s, void *p, size_t size) "s %p host %p size 0x%zx"
-- 
2.47.3


