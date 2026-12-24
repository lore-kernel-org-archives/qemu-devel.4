Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF2F606A339
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 17:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jma5NccS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgmj8-0003st-Ha; Thu, 24 Dec 2026 12:35:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <danielpaziyski@gmail.com>)
 id 1xgmj1-0003sG-4b
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 12:35:36 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <danielpaziyski@gmail.com>)
 id 1xgmiz-0004S4-C6
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 12:35:34 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd8323bf3fso2285795e9.2
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 09:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798133731; x=1798738531; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5hfm03ptJ4rhP22TdE1s5l5sNc57nLQnZLqasPZNMrU=;
 b=jma5NccSW/roamW2wM2/Z874Nrpss36SsMQ2MCFnDeFn7gGzniRcAQhmoXDP2tkZhT
 Helb0pcAwe2uCeBXdXfKuZa6n3+WPOl1BYu7cDvP8fzKF+nZbf1eulL7V34oEBum6dO6
 63vvwJg+ToWNoMwo32u6gReQoGoZ3vKb9klON1gztivB6+FOkpgFXW+FCvzfXfpLllO7
 WMYk2flGkm/INFafofYl7eTR+De3dAdnFhzbkcUpBsvW3laWvbQYRWOyvPXJlrgjiV7Q
 95lGeMYqFKtp8XZRWvls8rs4omPkY4FZtiEuJymR/q/X978GC/8zYLsZXSpIS6rqXi/b
 S8Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798133731; x=1798738531;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5hfm03ptJ4rhP22TdE1s5l5sNc57nLQnZLqasPZNMrU=;
 b=vuOhxmpRiSTH0GOqQWeEBnhk9knHJ6HC4E3TMuNz3RaYXikDJUY2epuhkNnsZbLRbC
 kPx8mr3Ds4EyD/ceAcNwreLaVgzl0kqU6p22vgUF7o5TTcylveF7RGdYWtSQTldfMfgM
 UTKtDEVEE9sU7wDq4aEshKKSAhBIkJsyjR5qvKvV/JAGQ6T4CRQiGRHRzChjD1gPfwcD
 FfUp6S7E32kutvoE8whp56pPagcLwd3t1G8xoJ7eu99jF2ThAklV8mc3Ln/t0CQziPpD
 5vHy7MpQEgEj+6Ne9VduDVqEpAmf+I+AkJGztE4vUvLFb6yixS3BnubQEYjQ8qLX8pVQ
 SxWw==
X-Forwarded-Encrypted: i=1;
 AL+hErGAVMkHtO+7f4TNcIy8LUD2Z+AKHOx4UOTwPnAHq/8TpyRd/vYE1CC3q4jmI4KYQgZl5WQjvALL5ZJ+@nongnu.org
X-Gm-Message-State: AB4q+uHZV3X6a1+grZBs5kzt7IZxPEFDv46NF024Xr+xbnCMHVhaes7J
 gXKCAeaZEdHDPWi7ezlqFPVygyphg8yC5D4kw3/xpX4uXDXbkJDNGtW8
X-Gm-Gg: AZFdTZd5XVcVP+HiBWF3S5RkJUfY9+hQFCRUE/GUVVDqytZkjrvDkfhqQ868D9diedv
 Exbc7Pr3YFLDy0B97m2HAP5XybogClZkakZHVAHQdCJ+IlMWnXmqdo0KW6Pwk4b+qD9kS86qRB1
 aCUe/iK+HFF7bpHIcMQGMgGitVxKKlgvB+MiEajIXPQPfjOPvkPX7bV1Irf4uMXJhG259ecNLJD
 WY3oJebAMkkpdUx2zZqeRNVKGWb/doZFKE1eyXeZ8Xdp/Ld7mJ0GxFRYV6XMfAVJ08ahDpdOMSQ
 32YTOIfHCtW/V/Wg7PzErblk4SzzwyBJufDjUUcs/A2rQACCNvPW1lWAgTTjA9SRoNMqIxlZeCL
 7DoV2vLT+tK3BjehCFspgYi4mgOjJrGRgVtMDpdkynInDW5C70z26Ju+HRfhbjv0d9SEkB20/26
 SoL8MMBvHvYWs9THyyAX4g74GHB3jrkb31QTvYDbx9vdDblDFP+wBHJ8K8DffWOyrsQjRoavNtN
 dnMdui473niKzpZvBTUv7Gfqq52U3wDBPwnfd/REcjybfSsNi9e30F1d3/SIabLFzyJYhAsbhFh
 KW/7Np9z2cUpzqD1CyzJXE9ozAlmiZ43AVAT0CHZQmOn+wLAv0wVzG2Ae5iLEWKDrINMlfwKqXx
 EfesOVbcKuDHZbQJcjpACXHW29u8=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id
 5b1f17b1804b1-4bdcf88f4ccmr162311825e9.1.1798133730829; 
 Thu, 24 Dec 2026 09:35:30 -0800 (PST)
Received: from AtiePC ([79.112.134.226]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d788e9sm311555995e9.5.2026.12.24.09.35.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 09:35:30 -0800 (PST)
From: Daniel Paziyski <danielpaziyski@gmail.com>
To: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Alexander Bulekov <alxndr@bu.edu>,
 qemu-devel@nongnu.org (open list:All patches CC here)
Cc: Daniel Paziyski <danielpaziyski@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Darren Kenny <darren.kenny@oracle.com>
Subject: [PATCH 1/2] libqos/qgraph: allow qobject extra_device_opts
Date: Thu, 24 Dec 2026 18:35:16 +0100
Message-ID: <20261224173518.217121-1-danielpaziyski@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=danielpaziyski@gmail.com; helo=mail-wm1-x32a.google.com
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

Some devices (e.g. vfio-user-pci) require as arguments a qobject, because the
types of some of its properties are not primitive and cannot be expressed as
regular QEMU properties. Modify libqos, qos-test and qos-fuzz so that on QEMU
command line construction, if a qobject is provided to a CONSUMED_BY edge's
extra_device_opts, the -device argument is built properly.

Signed-off-by: Daniel Paziyski <danielpaziyski@gmail.com>
---
 tests/qtest/fuzz/qos_fuzz.c | 11 +++++++++--
 tests/qtest/libqos/qgraph.c | 15 ++++++++++++---
 tests/qtest/qos-test.c      | 11 +++++++++--
 3 files changed, 30 insertions(+), 7 deletions(-)

diff --git a/tests/qtest/fuzz/qos_fuzz.c b/tests/qtest/fuzz/qos_fuzz.c
index 9ea6b1aef0..46cb753f14 100644
--- a/tests/qtest/fuzz/qos_fuzz.c
+++ b/tests/qtest/fuzz/qos_fuzz.c
@@ -132,8 +132,15 @@ static void walk_path(QOSGraphNode *orig_path, int len)
 
         /* append node command line + previous edge command line */
         if (path->command_line && etype == QEDGE_CONSUMED_BY) {
-            g_string_append(cmd_line, path->command_line);
-            g_string_append(cmd_line, after_device_str->str);
+            if (after_device_str->str[0] == '{') {
+                g_string_append_printf(cmd_line,
+                                       "-device '{\"driver\": \"%s\", %s'",
+                                       path->qemu_name ?: path->name,
+                                       after_device_str->str + 1);
+            } else {
+                g_string_append(cmd_line, path->command_line);
+                g_string_append(cmd_line, after_device_str->str);
+            }
             g_string_truncate(after_device_str, 0);
         }
 
diff --git a/tests/qtest/libqos/qgraph.c b/tests/qtest/libqos/qgraph.c
index 2029bf9804..5291a83415 100644
--- a/tests/qtest/libqos/qgraph.c
+++ b/tests/qtest/libqos/qgraph.c
@@ -33,7 +33,9 @@ struct QOSGraphEdge {
     void *arg;                /* just for QEDGE_CONTAINS
                                * and QEDGE_CONSUMED_BY */
     char *extra_device_opts;  /* added to -device option, "," is
-                               * automatically added
+                               * automatically added. If it starts
+                               * with '{', it is a qobject, and the
+                               * "driver" argument is added automatically.
                                */
     char *before_cmd_line;    /* added before node cmd_line */
     char *after_cmd_line;     /* added after -device options */
@@ -97,11 +99,18 @@ static void add_edge(const char *source, const char *dest,
 
     edge->before_cmd_line =
         opts->before_cmd_line ? g_strconcat(" ", opts->before_cmd_line, NULL) : NULL;
-    edge->extra_device_opts =
-        opts->extra_device_opts ? g_strconcat(",", opts->extra_device_opts, NULL) : NULL;
     edge->after_cmd_line =
         opts->after_cmd_line ? g_strconcat(" ", opts->after_cmd_line, NULL) : NULL;
 
+    if (opts->extra_device_opts) {
+        if (opts->extra_device_opts[0] == '{') {
+            edge->extra_device_opts = g_strdup(opts->extra_device_opts);
+        } else {
+            edge->extra_device_opts = g_strconcat(",", opts->extra_device_opts,
+                                                  NULL);
+        }
+    }
+
     QSLIST_INSERT_HEAD(list, edge, edge_list);
 }
 
diff --git a/tests/qtest/qos-test.c b/tests/qtest/qos-test.c
index 50fa0ceef3..ed4301c411 100644
--- a/tests/qtest/qos-test.c
+++ b/tests/qtest/qos-test.c
@@ -261,8 +261,15 @@ static void walk_path(QOSGraphNode *orig_path, int len)
 
         /* append node command line + previous edge command line */
         if (path->command_line && etype == QEDGE_CONSUMED_BY) {
-            g_string_append(cmd_line, path->command_line);
-            g_string_append(cmd_line, after_device_str->str);
+            if (after_device_str->str[0] == '{') {
+                g_string_append_printf(cmd_line,
+                                       "-device '{\"driver\": \"%s\", %s'",
+                                       path->qemu_name ?: path->name,
+                                       after_device_str->str + 1);
+            } else {
+                g_string_append(cmd_line, path->command_line);
+                g_string_append(cmd_line, after_device_str->str);
+            }
             g_string_truncate(after_device_str, 0);
         }
 
-- 
2.56.1


