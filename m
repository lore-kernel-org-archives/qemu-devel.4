Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0679A606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOR5nI49
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgZG0-0004dD-PS; Wed, 23 Dec 2026 22:12:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFJ-0004Gj-2R
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:12:02 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFF-0000MM-GO
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:11:59 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso1753889f8f.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798081916; x=1798686716; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=flhhpZlEmjdDY3eYjq4+xdAmtHO/zT2SaeTByfw1WN8=;
 b=cOR5nI49u5eRYBp4+GaLNSJqd2s+pOA8MDv9ejub5gbkkVx8bERRwugnM5u1FL/tuv
 7dQcmJqYCPwHilOApYIlfREgzSBUtFq8kT7ISOQD7TXVkq0JTYrLspb8sS/3Z8HUpcCC
 rQZYvgASVHpjO+ajavKJATojCUhilhpFvUC9L1ZMlI/azAKq2S/60uBcZ0XXHiVXf1bM
 9ZH3h6Ea8jUpbsHL8L1WvwmTmgHzQg7qG8zfO63X8KVggLHAQjdAcc1twEChctP5RZpL
 r7XHKtSLxlnEFb0HlY0Cm4pnd/YmsLkcXgU1rhjShCzG8HscSvlGgSt3iRGnWp7rfsmy
 gC1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798081916; x=1798686716;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=flhhpZlEmjdDY3eYjq4+xdAmtHO/zT2SaeTByfw1WN8=;
 b=rsnc7AI3DWhrZrCTQLIQALOmBpEzQlqJvWyTUKnlm0jK16nrhFZaBolz+nxn35wyzL
 zoUegHsgbyKLICqFrcP+GQj7h36CwvCBD5qYcTwN1wiQAgegA2NH4J9OPtpltWBgsbGJ
 JreISf3GmM+4JpvxRfSn7m4zLh0JHEqRTmOyJaxz0pCVT6whCPmiqRvhO+BGsMRTU8Xn
 MrHxmhtIOf4yjSLHvWC4+EjcQMMHRZE9EJ1C5GfzM8tg0nSAEVPO5YwJ83owXmZvtJ+V
 u42xp0dPd5Tb5GLt0pC2OQ3wUuVQGZgrqCzPiC32eMtyZ9ZnMXdccYWhWgzWLiLNlGWt
 ILPQ==
X-Gm-Message-State: AB4q+uE91l9Paa3OkJjDthS0T+MH4uc8B/S4I9FBqUxN8L3urdoIgQlo
 Uf6hmbPJoDWcnJdM+H9LnePE5Q2xwOIJywwDHtOtvSXnBGkcmQky9xkuy4WUqMByf466RQ==
X-Gm-Gg: AZFdTZfNeR6KpTdwErocOSp+CQzFss3JNvqUgUGmavGU6+FJdbwdyKgF5qJLZNJbgko
 9hlVKXCzAiaZJ9DWJe9QtO4aLirvg7tvzOsvcq7ol0vBHdxYGpiwQntp0sCNX0q2y7fifa9WACL
 v+farvadYKMr0fzSRZH9IfEv95Db2GwC8HyKut0Uvc4ULZ4r8/2Hj0kjHE2MqdGHcSnJNyL+zrd
 aDNX8mBGe+rCr1XByrXcNWV71A7xCDOI0tAqrw5PY7yPhWxZtBnRt0lvhhDh4HJsLI2wTwp2TK/
 6aC+ENeIR7FM5X8A2hW31btG8xVd6w6rsUjyLpHrXhdppSkrvsXg229oZzowPLTJT5L5Wg+A5wc
 oyW+JtWjaubnzI80YLxykDPFXMyitDvot8SHcIIfuW4gRqIAQd2cOLu9Nki9PG6UNJsGRGzJ2Yk
 YUx79xQmRhystYrj6dFTxi5zLG8sdWkNnizLfGGjyjbIDWaX/yQ7UNYTTKOHNebFfZJRLjPfROz
 YLr9bkwErNerYmwdkz9n+z79gQm70515b2qD38MPFihgLNO5ACpbTIfaB2kAMoPkp9SwgocRrDv
 AH+NiW28X8JfOwbaCv/OuA1alYPIv6qEH7veNoMuhiv8mANRnCNtAz+0/Bj9RVdwTIO2kugrwi1
 bwl6ZP85DVkoCzZdSoiu9
X-Received: by 2002:a05:6000:2904:b0:4e7:6093:3f33 with SMTP id
 ffacd0b85a97d-4effb7ab4cdmr13312256f8f.8.1798081915838; 
 Wed, 23 Dec 2026 19:11:55 -0800 (PST)
Received: from thinkpad-t470s.. (93-138-233-189.adsl.net.t-com.hr.
 [93.138.233.189]) by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm34503511f8f.23.2026.12.23.19.11.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 19:11:55 -0800 (PST)
From: Ruslan Ruslichenko <ruslichenko.r@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, artem_mygaiev@epam.com, volodymyr_babchuk@epam.com,
 alex.bennee@linaro.org, peter.maydell@linaro.org,
 francisco.iglesias@amd.com, edgar.iglesias@gmail.com, berrange@redhat.com,
 eugene@nuvacore.ai, Ruslan_Ruslichenko@epam.com,
 takahiro.nakata.wr@renesas.com, itai.handler@gmail.com,
 philmd@oss.qualcomm.com, mburton@qti.qualcomm.com,
 clement.mathieu--drif@bull.com, pbonzini@redhat.com,
 "Edgar E . Iglesias" <edgar.iglesias@amd.com>
Subject: [PATCH v3 07/15] hw/core: Add Remote Port protocol thread and
 handshake
Date: Thu, 24 Dec 2026 04:11:12 +0100
Message-ID: <20261224031120.1124583-8-ruslichenko.r@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
References: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=ruslichenko.r@gmail.com; helo=mail-wr1-x429.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>

Introduce main execution loop for the Remote Port protocol.
Creates a dedicated thread to manage the communication lifecycle.
This includes logic to read packets and manage RX queue.

Patch also implements handshake logic to verify protocol
versions and negotiate capabilities with remote peer.

Signed-off-by: Edgar E. Iglesias <edgar.iglesias@amd.com>
Signed-off-by: Takahiro Nakata <takahiro.nakata.wr@renesas.com>
Signed-off-by: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>
---
 hw/core/remote-port.c         | 305 +++++++++++++++++++++++++++++++++-
 hw/core/trace-events          |   5 +
 include/hw/core/remote-port.h |  29 ++++
 3 files changed, 338 insertions(+), 1 deletion(-)

diff --git a/hw/core/remote-port.c b/hw/core/remote-port.c
index 2b0f606d38..6cd6d6a896 100644
--- a/hw/core/remote-port.c
+++ b/hw/core/remote-port.c
@@ -25,6 +25,7 @@
 #include "hw/core/qdev-properties.h"
 #include "hw/core/qdev-properties-system.h"
 #include "qemu/cutils.h"
+#include "trace.h"
 
 #include "hw/core/remote-port-proto.h"
 #include "hw/core/remote-port.h"
@@ -32,6 +33,283 @@
 #define REMOTE_PORT_CLASS(klass)    \
      OBJECT_CLASS_CHECK(RemotePortClass, (klass), TYPE_REMOTE_PORT)
 
+static void rp_event_read_and_process(RemotePort *s);
+
+static void rp_fatal_error(RemotePort *s, const char *reason)
+{
+    error_report("%s: %s", s->prefix, reason);
+    exit(EXIT_FAILURE);
+}
+
+static ssize_t rp_recv(RemotePort *s, void *buf, size_t count)
+{
+    ssize_t r;
+
+    r = qemu_chr_fe_read_all(&s->chr, buf, count);
+    if (r <= 0) {
+        return r;
+    }
+    if (r != count) {
+        error_report("%s: Bad read, expected %zd but got %zd",
+                     s->prefix, count, r);
+        rp_fatal_error(s, "Bad read");
+    }
+
+    return r;
+}
+
+ssize_t rp_write(RemotePort *s, const void *buf, size_t count)
+{
+    ssize_t r;
+
+    qemu_mutex_lock(&s->write_mutex);
+    r = qemu_chr_fe_write_all(&s->chr, buf, count);
+    qemu_mutex_unlock(&s->write_mutex);
+    assert(r == count);
+    if (r <= 0) {
+        error_report("%s: Disconnected r=%zd buf=%p count=%zd",
+                     s->prefix, r, buf, count);
+        rp_fatal_error(s, "Bad write");
+    }
+    return r;
+}
+
+static unsigned int rp_has_work(RemotePort *s)
+{
+    unsigned int work = s->rx_queue.wpos - s->rx_queue.rpos;
+    return work;
+}
+
+static void rp_cmd_hello(RemotePort *s, struct rp_pkt *pkt)
+{
+    s->peer.version = pkt->hello.version;
+    if (pkt->hello.version.major != RP_VERSION_MAJOR) {
+        error_report("remote-port version missmatch remote=%d.%d local=%d.%d",
+                      pkt->hello.version.major, pkt->hello.version.minor,
+                      RP_VERSION_MAJOR, RP_VERSION_MINOR);
+        rp_fatal_error(s, "Bad version");
+    }
+
+    if (pkt->hello.caps.len) {
+        void *caps = (char *) pkt + pkt->hello.caps.offset;
+
+        rp_process_caps(&s->peer, caps, pkt->hello.caps.len);
+    }
+}
+
+static void rp_say_hello(RemotePort *s)
+{
+    struct rp_pkt_hello pkt;
+    uint32_t caps[] = {
+        CAP_BUSACCESS_EXT_BASE,
+        CAP_BUSACCESS_EXT_BYTE_EN,
+        CAP_WIRE_POSTED_UPDATES,
+    };
+    size_t len;
+
+    len = rp_encode_hello_caps(s->current_id++, 0, &pkt, RP_VERSION_MAJOR,
+                               RP_VERSION_MINOR,
+                               caps, caps, sizeof caps / sizeof caps[0]);
+    rp_write(s, (void *) &pkt, len);
+
+    if (sizeof caps) {
+        rp_write(s, caps, sizeof caps);
+    }
+}
+
+void rp_process(RemotePort *s)
+{
+    while (true) {
+        struct rp_pkt *pkt;
+        unsigned int rpos;
+        bool actioned = false;
+        RemotePortDevice *dev;
+        RemotePortDeviceClass *rpdc;
+
+        qemu_mutex_lock(&s->rsp_mutex);
+        if (!rp_has_work(s)) {
+            qemu_mutex_unlock(&s->rsp_mutex);
+            break;
+        }
+        rpos = s->rx_queue.rpos;
+
+        pkt = s->rx_queue.pkt[rpos].pkt;
+        trace_rp_process(s->prefix, s->rx_queue.rpos, s->rx_queue.wpos,
+                         pkt->hdr.cmd, pkt->hdr.dev);
+
+        /*
+         * To handle recursiveness, we need to advance the index
+         * index before processing the packet.
+         */
+        s->rx_queue.rpos++;
+        s->rx_queue.rpos %= ARRAY_SIZE(s->rx_queue.pkt);
+        qemu_mutex_unlock(&s->rsp_mutex);
+
+        dev = s->devs[pkt->hdr.dev];
+        if (dev) {
+            rpdc = REMOTE_PORT_DEVICE_GET_CLASS(dev);
+            if (rpdc->ops[pkt->hdr.cmd]) {
+                rpdc->ops[pkt->hdr.cmd](dev, pkt);
+                actioned = true;
+            }
+        }
+
+        switch (pkt->hdr.cmd) {
+        /* TBD */
+        default:
+            assert(actioned);
+        }
+
+        s->rx_queue.inuse[rpos] = false;
+        qemu_sem_post(&s->rx_queue.sem);
+    }
+}
+
+static void rp_event_read_and_process(RemotePort *s)
+{
+    event_notifier_test_and_clear(&s->event_notifier);
+
+    rp_process(s);
+}
+
+static void rp_event_read_cb(EventNotifier *n)
+{
+    RemotePort *s = container_of(n, RemotePort, event_notifier);
+
+    rp_event_read_and_process(s);
+}
+
+static void rp_event_notify(RemotePort *s)
+{
+    event_notifier_set(&s->event_notifier);
+}
+
+/* Handover a pkt to CPU or IO-thread context.  */
+static void rp_pt_handover_pkt(RemotePort *s, RemotePortDynPkt *dpkt)
+{
+    bool full;
+
+    /*
+     * Take the rsp lock around the wpos update, otherwise
+     * rp_wait_resp will race with us.
+     */
+    qemu_mutex_lock(&s->rsp_mutex);
+    s->rx_queue.wpos++;
+    s->rx_queue.wpos %= ARRAY_SIZE(s->rx_queue.pkt);
+    /*
+     * Ensure rx_queue index update is visible to consumer
+     * before signaling event, to prevent lost wakeup
+     */
+    smp_mb();
+    rp_event_notify(s);
+    qemu_cond_signal(&s->progress_cond);
+    qemu_mutex_unlock(&s->rsp_mutex);
+
+    do {
+        full = s->rx_queue.inuse[s->rx_queue.wpos];
+        if (full) {
+            trace_rp_pt_rx_queue_full(s->prefix, s->rx_queue.rpos,
+                                      s->rx_queue.wpos);
+            qemu_sem_timedwait(&s->rx_queue.sem, 2 * 1000);
+        }
+    } while (full);
+}
+
+static bool rp_pt_process_pkt(RemotePort *s, RemotePortDynPkt *dpkt)
+{
+    struct rp_pkt *pkt = dpkt->pkt;
+
+    trace_rp_pt_process_pkt(s->prefix, pkt->hdr.cmd, pkt->hdr.id, pkt->hdr.dev);
+
+    if (pkt->hdr.dev >= ARRAY_SIZE(s->devs)) {
+        /* FIXME: Respond with an error.  */
+        return true;
+    }
+
+    switch (pkt->hdr.cmd) {
+    case RP_CMD_hello:
+        rp_cmd_hello(s, pkt);
+        break;
+    case RP_CMD_read:
+    case RP_CMD_write:
+    case RP_CMD_interrupt:
+        rp_pt_handover_pkt(s, dpkt);
+        break;
+    default:
+        g_assert_not_reached();
+        break;
+    }
+    return false;
+}
+
+static int rp_read_pkt(RemotePort *s, RemotePortDynPkt *dpkt)
+{
+    struct rp_pkt *pkt = dpkt->pkt;
+    int used;
+    int r;
+
+    r = rp_recv(s, pkt, sizeof pkt->hdr);
+    if (r <= 0) {
+        return r;
+    }
+    used = rp_decode_hdr((void *) &pkt->hdr);
+    assert(used == sizeof pkt->hdr);
+
+    if (pkt->hdr.len) {
+        rp_dpkt_alloc(dpkt, sizeof pkt->hdr + pkt->hdr.len);
+        /* pkt may move due to realloc.  */
+        pkt = dpkt->pkt;
+        r = rp_recv(s, &pkt->hdr + 1, pkt->hdr.len);
+        if (r <= 0) {
+            return r;
+        }
+        rp_decode_payload(pkt);
+    }
+
+    return used + r;
+}
+
+static void *rp_protocol_thread(void *arg)
+{
+    RemotePort *s = REMOTE_PORT(arg);
+    unsigned int i;
+    int r;
+
+    /* Make sure we have a decent bufsize to start with.  */
+    rp_dpkt_alloc(&s->rsp, sizeof s->rsp.pkt->busaccess + 1024);
+    for (i = 0; i < ARRAY_SIZE(s->rx_queue.pkt); i++) {
+        rp_dpkt_alloc(&s->rx_queue.pkt[i],
+                      sizeof s->rx_queue.pkt[i].pkt->busaccess + 1024);
+        s->rx_queue.inuse[i] = false;
+    }
+
+    rp_say_hello(s);
+
+    while (1) {
+        RemotePortDynPkt *dpkt;
+        unsigned int wpos = s->rx_queue.wpos;
+        bool handled;
+
+        dpkt = &s->rx_queue.pkt[wpos];
+        s->rx_queue.inuse[wpos] = true;
+
+        r = rp_read_pkt(s, dpkt);
+        if (r <= 0) {
+            /* Disconnected.  */
+            break;
+        }
+        handled = rp_pt_process_pkt(s, dpkt);
+        if (handled) {
+            s->rx_queue.inuse[wpos] = false;
+        }
+    }
+
+    if (!s->finalizing) {
+        rp_fatal_error(s, "Disconnected");
+    }
+    return NULL;
+}
+
 static void rp_reset(void *opaque)
 {
     DeviceState *dev = opaque;
@@ -41,6 +319,9 @@ static void rp_reset(void *opaque)
         return;
     }
 
+    qemu_thread_create(&s->thread, "remote-port", rp_protocol_thread, s,
+                       QEMU_THREAD_JOINABLE);
+
     s->reset_done = true;
 }
 
@@ -49,6 +330,10 @@ static void rp_realize(DeviceState *dev, Error **errp)
     RemotePort *s = REMOTE_PORT(dev);
     Chardev *chr = NULL;
 
+    qemu_mutex_init(&s->write_mutex);
+    qemu_mutex_init(&s->rsp_mutex);
+    qemu_cond_init(&s->progress_cond);
+
     s->prefix = object_get_canonical_path(OBJECT(dev));
 
     if (s->chrdev_id) {
@@ -66,6 +351,18 @@ static void rp_realize(DeviceState *dev, Error **errp)
 
     s->chrdev = chr;
 
+    if (event_notifier_init(&s->event_notifier, 0) < 0) {
+        error_setg(errp,
+                   "Unable to initialize event notifier for remote port");
+        return;
+    }
+
+    aio_set_event_notifier(qemu_get_aio_context(), &s->event_notifier,
+                           rp_event_read_cb,
+                           NULL, NULL);
+
+    qemu_sem_init(&s->rx_queue.sem, ARRAY_SIZE(s->rx_queue.pkt) - 1);
+
     qemu_register_reset(rp_reset, dev);
 }
 
@@ -77,11 +374,17 @@ static void rp_unrealize(DeviceState *dev)
 
     qemu_unregister_reset(rp_reset, dev);
 
+    aio_set_event_notifier(qemu_get_aio_context(), &s->event_notifier,
+                            NULL, NULL, NULL);
+
     info_report("%s: Wait for remote-port to disconnect", s->prefix);
     qemu_chr_fe_disconnect(&s->chr);
+    if (s->reset_done) {
+        qemu_thread_join(&s->thread);
+    }
     qemu_chr_fe_deinit(&s->chr, false);
 
-    object_unparent(OBJECT(s->chrdev));
+    event_notifier_cleanup(&s->event_notifier);
 }
 
 static const VMStateDescription vmstate_rp = {
diff --git a/hw/core/trace-events b/hw/core/trace-events
index 2cf085ac66..612d5730b9 100644
--- a/hw/core/trace-events
+++ b/hw/core/trace-events
@@ -32,3 +32,8 @@ clock_set_mul_div(const char *clk, uint32_t oldmul, uint32_t mul, uint32_t olddi
 
 # cpu-common.c
 cpu_reset(int cpu_index) "%d"
+
+# remote-port.c
+rp_pt_process_pkt(const char *rp, uint32_t cmd, uint32_t id, uint32_t dev) "%s: cmd=0x%"PRIx32" id=0x%"PRIx32" dev=0x%"PRIx32
+rp_process(const char *rp, unsigned int rpos, unsigned int wpos, uint32_t cmd, uint32_t dev) "%s: io-thread rpos=%u wpos=%u cmd=0x%"PRIx32" dev=0x%"PRIx32
+rp_pt_rx_queue_full(const char *rp, unsigned int rpos, unsigned int wpos) "%s: rpos=%u wpos=%u"
diff --git a/include/hw/core/remote-port.h b/include/hw/core/remote-port.h
index dde54a40d9..2d8a191bce 100644
--- a/include/hw/core/remote-port.h
+++ b/include/hw/core/remote-port.h
@@ -16,6 +16,7 @@
 #include "chardev/char.h"
 #include "chardev/char-fe.h"
 #include "qobject/qdict.h"
+#include "qemu/event_notifier.h"
 
 #define TYPE_REMOTE_PORT_DEVICE "remote-port-device"
 
@@ -57,11 +58,35 @@ typedef struct RemotePortDeviceClass {
 struct RemotePort {
     DeviceState parent;
 
+    QemuThread thread;
+    EventNotifier event_notifier;
     Chardev *chrdev;
     CharFrontend chr;
     bool finalizing;
+    /* To serialize writes to fd.  */
+    QemuMutex write_mutex;
 
     char *chrdev_id;
+    struct rp_peer_state peer;
+
+    QemuMutex rsp_mutex;
+    QemuCond progress_cond;
+
+#define RX_QUEUE_SIZE 1024
+    struct {
+        /* This array must be sized minimum 2 and always a power of 2.  */
+        RemotePortDynPkt pkt[RX_QUEUE_SIZE];
+        bool inuse[RX_QUEUE_SIZE];
+        QemuSemaphore sem;
+        unsigned int wpos;
+        unsigned int rpos;
+    } rx_queue;
+
+    /*
+     * rsp holds responses for the remote side.
+     * Used by the slave.
+     */
+    RemotePortDynPkt rsp;
 
     const char *prefix;
     const char *remote_prefix;
@@ -73,4 +98,8 @@ struct RemotePort {
     RemotePortDevice *devs[REMOTE_PORT_MAX_DEVS];
 };
 
+void rp_process(RemotePort *s);
+
+ssize_t rp_write(RemotePort *s, const void *buf, size_t count);
+
 #endif
-- 
2.43.0


