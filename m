Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE00606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 00:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2745S6C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiKqO-0000tY-Op; Mon, 28 Dec 2026 19:13:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiKqL-0000t0-Tg
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 19:13:34 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiKqJ-0004fV-RH
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 19:13:33 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso3501142f8f.1
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 16:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798503210; x=1799108010; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PwPiFvhiIQR8r8+eHXe4Yv9iYxzWDAlVYSknFPEf62o=;
 b=E2745S6CzwwGAgCirovK4d8crVOADncsDPrYWVPWpd5DOUL/22+/tQI1Kj83oXtO+U
 SWm42Ki3OuJZ2j+K/cPZH0vKk8DZ+viKNsfs9/edhvcElmajcAuHFcn8D50CNBxpn22s
 oY8dGpdK1+UVX9hpf274AwPIiJCQATuY0q+miYBlob9UN6vyfF1EhCPN+oARvnVgZ4qw
 zZornJCk8jVVwVe8w59nh/tZJwAdxTBnd/ZDK3WEsaO0CT0IplZHI/AhS0szQJiCVGT1
 VuOmBaUCdnYs+tjAE9vGbCLZdQZSd3l7doaWYiZS8WpINvVL0GYA7BRE6cwoyY2VfO9P
 4eag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798503210; x=1799108010;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PwPiFvhiIQR8r8+eHXe4Yv9iYxzWDAlVYSknFPEf62o=;
 b=c6KRtAOeVKuep2VzMkfDGediR3bRAoJpqn3AE+LctCOCrbcfPawjRPCML70UGUSQ31
 4Qr0FY8RTEXsVNqtfWiUTnJYDbEtkbKHLTTgu5Sz2N0WxwSVlVMtgwrMXHKKJWx7vAFS
 DFK9yTJ5Xkf+Y7lJkrOUnmn5ItqCNn8ICqMNaNztMATAlnl8s5bUb3Fc5C1zwKUabDmL
 4hcNBT+wb5XmgV4p/TLbjLpdRCMwt1swUanxqB4Eby2ruso2cuwrRbPSeLpqGpV7X7i2
 n9VoUu8KNjgAAmsWkaZsfK39tbowxVfEILJt5V6vUULEPcNGjilc6rJopXELpYZrE6vr
 7+lw==
X-Gm-Message-State: AB4q+uGYxkmI1zTcZYuGhudyiAe+wSNyL7Nb4Zd/HZe91XyoHzwpFaJR
 DJ+Zh8qFN/jMQBw4yjjZI/GBhe3LpBG99PgSsgJXIeKdHP6aPkX1KO2B
X-Gm-Gg: AZFdTZcbotLAIs6rSSg8rN+NDbauG+PoB3LnDcy8eFKAI0BE7pFgwW8TtgI6zkr0oh1
 C7KbrLcftwKnL6gbzWaQ/aMulHv16bmz+1O9a6ldTbH96OZkmfZDXkQtwA/XHhO3zBhxukP6l1v
 UhCYyORjNfLI2j/PGqZxEMqQ6GwzLXeNctomjKS5sDFISLHlws0DbMl8eaj5Oz4KeL882w90U4J
 ISA+vGvwwdU3Sv+DiAJFmudL5u/sYZprNV9SAvBByxn49tcqa2kddi05Le9BwgdmzbCoCLO8PMJ
 cFFuzoUVUNhFyjYNep28/sfWRRow+ansTSwRs8J77VljG69qKf82uTzq5YEhgQPTZy2wuwLNf3A
 GiolhgCLJg28L2/nxF/DIHVMom8zXwR2ZRfmDBRp+X1o1I2dFnMb1CclDy+pFLpO5ivQgf3CFJU
 gBFReF0G0HkGecXeFdQ4T5jFm/I42mlS7ADV7PDbSf3Qr23t45J1n+whPxFygWU2vEcSi22nzR3
 4TF6TDeJYxsUdeuFe3k4I7GimlfFiFvkfQeHzXBIAUaMkchL8FQLAk9avLegJzxPd/G8fDVmWkY
 0b6l2rPzga7Svom26mKoGInS+NKpXT1YgWbkO5wQzsqzsjJsqg9SsiOngwzdwX7vPKkVkeJc3lU
 /xI0Xwk6TUcmWVX6AP5F6vJaoRP9ctI9mCAS1LfleBWEYMRByK489Bibq41znSrdxEiKpEeqSJq
 lwGPsU
X-Received: by 2002:a05:6000:610:b0:4f1:6f42:2c14 with SMTP id
 ffacd0b85a97d-4f16f422d63mr6077088f8f.1.1798503210283; 
 Mon, 28 Dec 2026 16:13:30 -0800 (PST)
Received: from tim-m2.local
 (dynamic-2a02-3100-5f6a-cf00-31be-5075-d821-02b1.310.pool.telefonica.de.
 [2a02:3100:5f6a:cf00:31be:5075:d821:2b1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm37540603f8f.39.2026.12.28.16.13.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 16:13:28 -0800 (PST)
From: Tim Pambor <timpambor@gmail.com>
Date: Tue, 29 Dec 2026 01:13:13 +0100
Subject: [PATCH 2/2] net: accept stream, dgram and JSON syntax in -nic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-modern-nic-v1-2-f5ebe653144c@gmail.com>
References: <20261229-modern-nic-v1-0-f5ebe653144c@gmail.com>
In-Reply-To: <20261229-modern-nic-v1-0-f5ebe653144c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@redhat.com>, 
 Michael Roth <michael.roth@amd.com>, Jason Wang <jasowangio@gmail.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Tim Pambor <timpambor@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=timpambor@gmail.com; helo=mail-wr1-x42d.google.com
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit f3eedcddba ("qapi: net: introduce a way to bypass
qemu_opts_parse_noisily()"), -netdev can parse its argument with QAPI,
which the stream and dgram backends need for their nested socket
addresses. -nic still only uses QemuOpts, so it cannot configure these
backends:

  $ qemu-system-arm -M lm3s6965evb \
      -nic stream,server=on,addr.type=unix,addr.path=x.sock
  Parameter 'type' is missing

Detect modern syntax like -netdev does, and parse it as a QAPI Netdev.

"model" and "mac" configure the NIC rather than the backend, so take
them out of the parsed arguments first. "id" and "type" stay optional,
as in the traditional syntax.

Signed-off-by: Tim Pambor <timpambor@gmail.com>
---
 include/net/net.h |   1 +
 net/net.c         | 139 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 qemu-options.hx   |   4 +-
 system/vl.c       |   6 ++-
 4 files changed, 147 insertions(+), 3 deletions(-)

diff --git a/include/net/net.h b/include/net/net.h
index c2fd451f17..0f033c98e3 100644
--- a/include/net/net.h
+++ b/include/net/net.h
@@ -326,6 +326,7 @@ struct NICInfo {
 extern NetClientStateList net_clients;
 bool netdev_is_modern(const char *optstr);
 void netdev_parse_modern(const char *optstr);
+void nic_parse_modern(const char *optstr);
 void net_client_parse(QemuOptsList *opts_list, const char *optstr);
 void show_netdevs(void);
 void net_init_clients(void);
diff --git a/net/net.c b/net/net.c
index 7c7fb4bd30..9e19039854 100644
--- a/net/net.c
+++ b/net/net.c
@@ -37,6 +37,7 @@
 #include "qapi/qapi-commands-net.h"
 #include "qapi/qapi-visit-net.h"
 #include "qobject/qdict.h"
+#include "qobject/qstring.h"
 #include "qapi/qmp/qerror.h"
 #include "qemu/error-report.h"
 #include "qemu/mem-reentrancy.h"
@@ -77,6 +78,19 @@ typedef QSIMPLEQ_HEAD(, NetdevQueueEntry) NetdevQueue;
 
 static NetdevQueue nd_queue = QSIMPLEQ_HEAD_INITIALIZER(nd_queue);
 
+/* -nic options parsed with modern syntax, see nic_parse_modern() */
+typedef struct NicQueueEntry {
+    Netdev *nd;
+    char *model;
+    char *mac;
+    Location loc;
+    QSIMPLEQ_ENTRY(NicQueueEntry) entry;
+} NicQueueEntry;
+
+typedef QSIMPLEQ_HEAD(, NicQueueEntry) NicQueue;
+
+static NicQueue nic_queue = QSIMPLEQ_HEAD_INITIALIZER(nic_queue);
+
 static GHashTable *nic_model_help;
 
 static int nb_nics;
@@ -1974,6 +1988,51 @@ out:
     return ret;
 }
 
+/*
+ * -nic counterpart of net_client_init1() for entries parsed by
+ * nic_parse_modern(): mirrors the nd_table bookkeeping of net_param_nic().
+ */
+static int nic_init_modern1(NicQueueEntry *e, Error **errp)
+{
+    int idx;
+    NICInfo *ni;
+
+    if (is_nic_model_help_option(e->model)) {
+        return 0;
+    }
+
+    idx = nic_get_free_idx();
+    if (idx == -1 || nb_nics >= MAX_NICS) {
+        error_setg(errp, "no more on-board/default NIC slots available");
+        return -1;
+    }
+
+    ni = &nd_table[idx];
+    memset(ni, 0, sizeof(*ni));
+    ni->model = g_steal_pointer(&e->model);
+
+    if (e->mac) {
+        if (net_parse_macaddr(ni->macaddr.a, e->mac)) {
+            error_setg(errp, "invalid syntax for ethernet address");
+            return -1;
+        }
+        if (is_multicast_ether_addr(ni->macaddr.a)) {
+            error_setg(errp, "NIC cannot have multicast MAC address");
+            return -1;
+        }
+    }
+    qemu_macaddr_default_if_unset(&ni->macaddr);
+
+    if (net_client_init1(e->nd, true, errp) < 0) {
+        return -1;
+    }
+
+    ni->netdev = qemu_find_netdev(e->nd->id);
+    ni->used = true;
+    nb_nics++;
+    return 0;
+}
+
 static void netdev_init_modern(void)
 {
     while (!QSIMPLEQ_EMPTY(&nd_queue)) {
@@ -1988,6 +2047,22 @@ static void netdev_init_modern(void)
     }
 }
 
+static void nic_init_modern(void)
+{
+    while (!QSIMPLEQ_EMPTY(&nic_queue)) {
+        NicQueueEntry *e = QSIMPLEQ_FIRST(&nic_queue);
+
+        QSIMPLEQ_REMOVE_HEAD(&nic_queue, entry);
+        loc_push_restore(&e->loc);
+        nic_init_modern1(e, &error_fatal);
+        loc_pop(&e->loc);
+        qapi_free_Netdev(e->nd);
+        g_free(e->model);
+        g_free(e->mac);
+        g_free(e);
+    }
+}
+
 void net_init_clients(void)
 {
     net_change_state_entry =
@@ -2000,6 +2075,8 @@ void net_init_clients(void)
     qemu_opts_foreach(qemu_find_opts("netdev"), net_init_netdev, NULL,
                       &error_fatal);
 
+    nic_init_modern();
+
     qemu_opts_foreach(qemu_find_opts("nic"), net_param_nic, NULL,
                       &error_fatal);
 
@@ -2060,6 +2137,68 @@ void netdev_parse_modern(const char *optstr)
     QSIMPLEQ_INSERT_TAIL(&nd_queue, nd, entry);
 }
 
+/*
+ * Remove string member @key from @args and return its value.
+ * Return NULL without setting an error if there is no such member.
+ */
+static char *nic_take_str(QDict *args, const char *key, Error **errp)
+{
+    QObject *obj = qdict_get(args, key);
+    QString *qstr = qobject_to(QString, obj);
+    char *str;
+
+    if (!obj) {
+        return NULL;
+    }
+    if (!qstr) {
+        error_setg(errp, "Invalid parameter type for '%s', expected: string",
+                   key);
+        return NULL;
+    }
+
+    str = g_strdup(qstring_get_str(qstr));
+    qdict_del(args, key);
+    return str;
+}
+
+/*
+ * nic_parse_modern() is the -nic counterpart of netdev_parse_modern().
+ * It differs in two ways: "model" and "mac" configure the NIC rather than
+ * the backend, so they are taken out before the rest is visited as a
+ * Netdev; and "type" and "id" are optional, like in net_param_nic().
+ */
+void nic_parse_modern(const char *optstr)
+{
+    bool is_json;
+    QDict *args;
+    Visitor *v;
+    NicQueueEntry *e;
+
+    args = qobject_input_parse_str(optstr, "type", &is_json, &error_fatal);
+
+    e = g_new0(NicQueueEntry, 1);
+    e->model = nic_take_str(args, "model", &error_fatal);
+    e->mac = nic_take_str(args, "mac", &error_fatal);
+
+    if (!qdict_haskey(args, "type")) {
+        qdict_put_str(args, "type", "user");
+    }
+    if (!qdict_haskey(args, "id")) {
+        g_autofree char *id = id_generate(ID_NET);
+
+        qdict_put_str(args, "id", id);
+    }
+
+    v = is_json ? qobject_input_visitor_new(QOBJECT(args))
+                : qobject_input_visitor_new_keyval(QOBJECT(args));
+    qobject_unref(args);
+    visit_type_Netdev(v, NULL, &e->nd, &error_fatal);
+    visit_free(v);
+    loc_save(&e->loc);
+
+    QSIMPLEQ_INSERT_TAIL(&nic_queue, e, entry);
+}
+
 void net_client_parse(QemuOptsList *opts_list, const char *optstr)
 {
     if (!qemu_opts_parse_noisily(opts_list, optstr, true)) {
diff --git a/qemu-options.hx b/qemu-options.hx
index 5fe9d73eaa..7a6f2f0bf6 100644
--- a/qemu-options.hx
+++ b/qemu-options.hx
@@ -3181,7 +3181,7 @@ DEF("nic", HAS_ARG, QEMU_OPTION_nic,
 #ifdef CONFIG_VMNET
     "vmnet-host|vmnet-shared|vmnet-bridged|"
 #endif
-    "socket][,option][,...][mac=macaddr]\n"
+    "stream|dgram|socket][,option][,...][mac=macaddr]\n"
     "                initialize an on-board / default host NIC (using MAC address\n"
     "                macaddr) and connect it to the given host network backend\n"
     "-nic none       use it alone to have zero network devices (the default is to\n"
@@ -3216,7 +3216,7 @@ DEF("net", HAS_ARG, QEMU_OPTION_net,
     "                old way to initialize a host network interface\n"
     "                (use the -netdev option if possible instead)\n", QEMU_ARCH_ALL)
 SRST
-``-nic [tap|passt|bridge|user|l2tpv3|vde|netmap|af-xdp|vhost-user|socket][,...][,mac=macaddr][,model=mn]``
+``-nic [tap|passt|bridge|user|l2tpv3|vde|netmap|af-xdp|vhost-user|stream|dgram|socket][,...][,mac=macaddr][,model=mn]``
     This option is a shortcut for configuring both the on-board
     (default) guest NIC hardware and the host network backend in one go.
     The host backend options are the same as with the corresponding
diff --git a/system/vl.c b/system/vl.c
index 09574eb685..90f2752eb3 100644
--- a/system/vl.c
+++ b/system/vl.c
@@ -3065,7 +3065,11 @@ void qemu_init(int argc, char **argv)
                 break;
             case QEMU_OPTION_nic:
                 default_net = 0;
-                net_client_parse(qemu_find_opts("nic"), optarg);
+                if (netdev_is_modern(optarg)) {
+                    nic_parse_modern(optarg);
+                } else {
+                    net_client_parse(qemu_find_opts("nic"), optarg);
+                }
                 break;
             case QEMU_OPTION_net:
                 default_net = 0;

-- 
2.55.0


