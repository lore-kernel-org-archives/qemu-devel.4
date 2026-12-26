Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AAC606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=LKzgJ/5B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTt0-0000zd-D2; Sat, 26 Dec 2026 10:40:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTsx-0000yP-Fv; Sat, 26 Dec 2026 10:40:43 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTsv-0001VY-5d; Sat, 26 Dec 2026 10:40:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=ozPtyw2Q/FNV2ydWS4aur9h11gzvN0/wOjtX8FRuydQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=LKzgJ/5B3GJLltvAtLz6pU15mbJYZGnaq7M+ZdqCWGw6QziREKdysZk4O6Zwg02S3
 98ixokZs51GkrfOrIW5LKZLcghsdVwLsxjj5NffEttEwyWIU0i0DMeEhMVcIutsder
 5HDkLeCNxllWFKFZPQfQHdHymX/K5ETlR9lqvi6mcy5ED5hB0i7qQdE4xQG8T9WdMh
 bMVPClvWvXKjD+WTm480RBpV/dXZhDEHKJIUQjqH1ZUgV6KUyrCFBxKmchrUEZlPJf
 EgzUgdrbc9xO83dHqAV0HquBlJD4BRnH1x3XVwOGKD1y99uV8h/Ki/sA15tAQ+7dse
 C0f85Inq8/mzQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id B6CE31F6408;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id B44FA4802E6;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 300AA107B31; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Thomas Huth <thuth@redhat.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 Michael S. Tsirkin <mst@redhat.com>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 65/92] util/qemu-timer: Add MemReentrancyGuard to
 timer_{init, new}_full()
Date: Sat, 26 Dec 2026 18:37:51 +0300
Message-ID: <20261226153825.1140725-13-mjt@tls.msk.ru>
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

Add a MemReentrancyGuard parameter to timer_init_full() and
timer_new_full(), so callers can specify a guard if they want to.
Since there are not many direct callers of these two "full" functions
we add the parameter here rather than having a new function
timer_init_full_guarded().

In a following commit we'll add _guarded() versions of some of the
simpler timer initialization functions, which are what most callers
will probably prefer over timer_init_full().

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Thomas Huth <thuth@redhat.com>
Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Message-id: 20261215190627.3850482-4-peter.maydell@linaro.org
Message-id: 20261204131946.2175006-4-peter.maydell@linaro.org
(cherry picked from commit 967aea5313cb5a8409967da0e3734bf7a1829157)
(Mjt: context fixup in rust/qemu-api/src/timer.rs)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/include/block/aio.h b/include/block/aio.h
index 99ff48420b1..9dddf1db7ec 100644
--- a/include/block/aio.h
+++ b/include/block/aio.h
@@ -540,7 +540,7 @@ static inline QEMUTimer *aio_timer_new_with_attrs(AioContext *ctx,
                                                   int scale, int attributes,
                                                   QEMUTimerCB *cb, void *opaque)
 {
-    return timer_new_full(&ctx->tlg, type, scale, attributes, cb, opaque);
+    return timer_new_full(&ctx->tlg, type, scale, attributes, cb, opaque, NULL);
 }
 
 /**
@@ -560,7 +560,7 @@ static inline QEMUTimer *aio_timer_new(AioContext *ctx, QEMUClockType type,
                                        int scale,
                                        QEMUTimerCB *cb, void *opaque)
 {
-    return timer_new_full(&ctx->tlg, type, scale, 0, cb, opaque);
+    return timer_new_full(&ctx->tlg, type, scale, 0, cb, opaque, NULL);
 }
 
 /**
@@ -582,7 +582,7 @@ static inline void aio_timer_init_with_attrs(AioContext *ctx,
                                              int scale, int attributes,
                                              QEMUTimerCB *cb, void *opaque)
 {
-    timer_init_full(ts, &ctx->tlg, type, scale, attributes, cb, opaque);
+    timer_init_full(ts, &ctx->tlg, type, scale, attributes, cb, opaque, NULL);
 }
 
 /**
@@ -602,7 +602,7 @@ static inline void aio_timer_init(AioContext *ctx,
                                   int scale,
                                   QEMUTimerCB *cb, void *opaque)
 {
-    timer_init_full(ts, &ctx->tlg, type, scale, 0, cb, opaque);
+    timer_init_full(ts, &ctx->tlg, type, scale, 0, cb, opaque, NULL);
 }
 
 /**
diff --git a/include/qemu/timer.h b/include/qemu/timer.h
index 044736da83f..2bffe1100ac 100644
--- a/include/qemu/timer.h
+++ b/include/qemu/timer.h
@@ -403,6 +403,8 @@ int64_t timerlistgroup_deadline_ns(QEMUTimerListGroup *tlg);
  * @attributes: 0, or one or more OR'ed QEMU_TIMER_ATTR_<id> values
  * @cb: the callback to be called when the timer expires
  * @opaque: the opaque pointer to be passed to the callback
+ * @reentrancy_guard: A guard set when entering @cb to prevent
+ *    device-reentrancy issues. Optional; NULL for no guard.
  *
  * Initialise a timer with the given scale and attributes,
  * and associate it with timer list for given clock @type in @timer_list_group
@@ -415,7 +417,8 @@ int64_t timerlistgroup_deadline_ns(QEMUTimerListGroup *tlg);
 void timer_init_full(QEMUTimer *ts,
                      QEMUTimerListGroup *timer_list_group, QEMUClockType type,
                      int scale, int attributes,
-                     QEMUTimerCB *cb, void *opaque);
+                     QEMUTimerCB *cb, void *opaque,
+                     MemReentrancyGuard *reentrancy_guard);
 
 /**
  * timer_init:
@@ -432,7 +435,7 @@ void timer_init_full(QEMUTimer *ts,
 static inline void timer_init(QEMUTimer *ts, QEMUClockType type, int scale,
                               QEMUTimerCB *cb, void *opaque)
 {
-    timer_init_full(ts, NULL, type, scale, 0, cb, opaque);
+    timer_init_full(ts, NULL, type, scale, 0, cb, opaque, NULL);
 }
 
 /**
@@ -494,6 +497,8 @@ static inline void timer_init_ms(QEMUTimer *ts, QEMUClockType type,
  * @attributes: 0, or one or more OR'ed QEMU_TIMER_ATTR_<id> values
  * @cb: the callback to be called when the timer expires
  * @opaque: the opaque pointer to be passed to the callback
+ * @reentrancy_guard: A guard set when entering @cb to prevent
+ *    device-reentrancy issues. Optional; NULL for no guard.
  *
  * Create a new timer with the given scale and attributes,
  * and associate it with timer list for given clock @type in @timer_list_group
@@ -516,10 +521,12 @@ static inline void timer_init_ms(QEMUTimer *ts, QEMUClockType type,
 static inline QEMUTimer *timer_new_full(QEMUTimerListGroup *timer_list_group,
                                         QEMUClockType type,
                                         int scale, int attributes,
-                                        QEMUTimerCB *cb, void *opaque)
+                                        QEMUTimerCB *cb, void *opaque,
+                                        MemReentrancyGuard *reentrancy_guard)
 {
     QEMUTimer *ts = g_new0(QEMUTimer, 1);
-    timer_init_full(ts, timer_list_group, type, scale, attributes, cb, opaque);
+    timer_init_full(ts, timer_list_group, type, scale, attributes,
+                    cb, opaque, reentrancy_guard);
     return ts;
 }
 
@@ -541,7 +548,7 @@ static inline QEMUTimer *timer_new_full(QEMUTimerListGroup *timer_list_group,
 static inline QEMUTimer *timer_new(QEMUClockType type, int scale,
                                    QEMUTimerCB *cb, void *opaque)
 {
-    return timer_new_full(NULL, type, scale, 0, cb, opaque);
+    return timer_new_full(NULL, type, scale, 0, cb, opaque, NULL);
 }
 
 /**
diff --git a/net/slirp.c b/net/slirp.c
index 9657e86a841..28273d12571 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -218,7 +218,7 @@ static void *net_slirp_timer_new_opaque(SlirpTimerId id,
     t->cb_opaque = cb_opaque;
     timer_init_full(&t->timer, NULL, QEMU_CLOCK_VIRTUAL,
                     SCALE_MS, QEMU_TIMER_ATTR_EXTERNAL,
-                    net_slirp_timer_cb, t);
+                    net_slirp_timer_cb, t, NULL);
     return t;
 }
 #else
@@ -228,7 +228,7 @@ static void *net_slirp_timer_new(SlirpTimerCb cb,
     SlirpTimer *t = g_new(SlirpTimer, 1);
     timer_init_full(&t->timer, NULL, QEMU_CLOCK_VIRTUAL,
                     SCALE_MS, QEMU_TIMER_ATTR_EXTERNAL,
-                    cb, cb_opaque);
+                    cb, cb_opaque, NULL);
     return t;
 }
 #endif
diff --git a/rust/qemu-api/src/timer.rs b/rust/qemu-api/src/timer.rs
index f0b04ef95d7..8de7874a1a6 100644
--- a/rust/qemu-api/src/timer.rs
+++ b/rust/qemu-api/src/timer.rs
@@ -82,6 +82,7 @@ pub fn init_full<'timer, 'opaque: 'timer, T, F>(
                 attributes as c_int,
                 Some(timer_cb),
                 (opaque as *const T).cast::<c_void>() as *mut c_void,
+                ::core::ptr::null_mut(),
             )
         }
     }
diff --git a/tests/unit/ptimer-test-stubs.c b/tests/unit/ptimer-test-stubs.c
index 8c9407c560a..ddf9b763586 100644
--- a/tests/unit/ptimer-test-stubs.c
+++ b/tests/unit/ptimer-test-stubs.c
@@ -37,7 +37,8 @@ bool qtest_allowed;
 void timer_init_full(QEMUTimer *ts,
                      QEMUTimerListGroup *timer_list_group, QEMUClockType type,
                      int scale, int attributes,
-                     QEMUTimerCB *cb, void *opaque)
+                     QEMUTimerCB *cb, void *opaque,
+                     MemReentrancyGuard *reentrancy_guard)
 {
     if (!timer_list_group) {
         timer_list_group = &main_loop_tlg;
@@ -48,6 +49,7 @@ void timer_init_full(QEMUTimer *ts,
     ts->scale = scale;
     ts->attributes = attributes;
     ts->expire_time = -1;
+    ts->reentrancy_guard = reentrancy_guard;
 }
 
 void timer_mod(QEMUTimer *ts, int64_t expire_time)
diff --git a/ui/input.c b/ui/input.c
index 147e69c1c3c..f5dd5c5afb9 100644
--- a/ui/input.c
+++ b/ui/input.c
@@ -421,7 +421,8 @@ void qemu_input_event_send_key_delay(uint32_t delay_ms)
     if (!kbd_timer) {
         kbd_timer = timer_new_full(NULL, QEMU_CLOCK_VIRTUAL,
                                    SCALE_MS, QEMU_TIMER_ATTR_EXTERNAL,
-                                   qemu_input_queue_process, &kbd_queue);
+                                   qemu_input_queue_process, &kbd_queue,
+                                   NULL);
     }
     if (queue_count < queue_limit) {
         qemu_input_queue_delay(&kbd_queue, kbd_timer,
diff --git a/util/qemu-timer.c b/util/qemu-timer.c
index 8f99af9cf4e..5484bef6aa0 100644
--- a/util/qemu-timer.c
+++ b/util/qemu-timer.c
@@ -351,7 +351,8 @@ int qemu_poll_ns(GPollFD *fds, guint nfds, int64_t timeout)
 void timer_init_full(QEMUTimer *ts,
                      QEMUTimerListGroup *timer_list_group, QEMUClockType type,
                      int scale, int attributes,
-                     QEMUTimerCB *cb, void *opaque)
+                     QEMUTimerCB *cb, void *opaque,
+                     MemReentrancyGuard *reentrancy_guard)
 {
     if (!timer_list_group) {
         timer_list_group = &main_loop_tlg;
@@ -362,7 +363,7 @@ void timer_init_full(QEMUTimer *ts,
     ts->scale = scale;
     ts->attributes = attributes;
     ts->expire_time = -1;
-    ts->reentrancy_guard = NULL;
+    ts->reentrancy_guard = reentrancy_guard;
 }
 
 void timer_deinit(QEMUTimer *ts)
-- 
2.47.3


