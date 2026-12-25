Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7515606A32A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 05:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJFycjDR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgy6f-0004BP-8P; Fri, 25 Dec 2026 00:44:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xgy6V-00049F-Uf
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 00:44:37 -0500
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xgy6U-0004fN-6J
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 00:44:35 -0500
Received: by mail-dl1-x122e.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so3683541c88.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 21:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798177472; x=1798782272; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0u7KGwUc8XpcDuNWPZCl7i+Me2XUJ11B3jzKaxS6qHY=;
 b=hJFycjDREVXnMows8OArXHGDZ729cJqPAJbzmqKbg02R+gjHcDjDzhJVI/UPLXTlEs
 omP97ZG9czNusU3/i/fSFUfsIFjOwpdk40xnd0AVZ1eNAscuQY1t7SRlQQe9gfh6qIki
 ZP32KcaBDV2/SpI0VmdWIqOzMVFRpOd3ML09SqTuZ1lkZ0sG/7MyRvLwapk9y47XQEaG
 yajkvAIHPJUM07c8pnOAOJSmZoMdRvsq7HVoonYFP9qeCmxF6hk0f+mDATGUxNb/XUhB
 VS9PGao0DGLuW4M/aQaYMn8Ti6U5NJ/Ez8aFKVC5G3apsuRKFfacv3o+nsx0kvkYffE5
 MAEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798177472; x=1798782272;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0u7KGwUc8XpcDuNWPZCl7i+Me2XUJ11B3jzKaxS6qHY=;
 b=waQnuwLc4F0fu407v07GPckKgCO2/PDKWV4zn4613CxoTo12XlwsE/fyO+R8eOp7ci
 MT783syUzcJn4WJBbR83LeL0GyB1pjCFY5LHCT7N0vowX47hLMPBdOMQnFyXIwN/olX7
 Kz1f1mS6HisHpyltfhsCqbBBJur+OF8061HupgExzpQ/oNMn1iCls+53TMy+lLE/yHB1
 J76B7ZYI8v2tAhz55s0+HQsJ5bJKUBLcMVeQc2SEd4GiNmuFUFf1DPwHGEHAhib2VJcS
 O8g4cLTqpTiaKXe8DlUTVmSx6CRBgReIn3bUmf4MjgG+x/3n1xviyVTt/13uzizXfy3G
 X8Ew==
X-Gm-Message-State: AB4q+uGXy570hphSZeioYvTCnNPBsih1URh2EHELRk7KEf9v65l7W8mn
 wNAs9IRjMTO/bVAcor/LqMkW6eTYC6IaRSrZrOK+y+27T6cWkGmc6kN+5ACzHg==
X-Gm-Gg: AZFdTZcvJrmy+nRDQoJb472Unk/gsPvt0R/PkOfr9zSTmwuNnR09JJGdAk96TeBkvX6
 pAZLN0rCSZevEo51pPlTtlO1E0Lpk8xfbewF0n3NfW3oMK/wC6vit3HHp6s9vvBw6Fwza51fm4w
 b5ghC2uWKFdj2btmgot1V11dj06Z9Ca0hcPJWDUC1BXmJvccCP1L//ahSiHafB56l/3ILvJpQdr
 +8Qk7aOL01ZvW2zzbKmwowkF7X+2DYQ2mzUgGfOEn013urSmeDNBKVPM+H7U1rFakzD/foywAxL
 8a/m9qxQdWxKSg3NMMhGsbsDabILfjrkStom1RF4iVq41STLewudtf9yFlUaww9db3eO7tFrYB9
 +xINe7tLlq8CBMrDtb4hICDUunsbNTUwKbm1L583j1fKFOzhneLe3qWqjQWzrVobLbANfR8c0Iq
 sTam3sozlKkdmQgC6BhpXYELPrpFlGMSqdpcyXTHqfGKv6MuwXOCz0NfMSW6WE60aluvpoYAokb
 FzdnnnU91oWx4WS9QQW5GNM9tZLzJVVV92APpO1zWwo1agNi/BlDn2MymtnREXcKN4Yu9V2A7wS
 TFZQeYslqkZ7gx3cTAZaoFThlQMXWcCgF3SFmgi2b7Qz3PrnAWjP9qocuDcS2SGhHmF7yQzNmr8
 murshexaPHbvaJ1EN9cbI6HeKI+qUOb7l6ZfV
X-Received: by 2002:a05:701a:cc17:10b0:1b5:bcec:8fa8 with SMTP id
 a92af1059eb24-1c9b731bc51mr10029825c88.23.1798177472364; 
 Thu, 24 Dec 2026 21:44:32 -0800 (PST)
Received: from sjc-mpif4.attlocal.net
 ([2600:1700:38c1:3ae0:a032:f7a4:19f9:4da7])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160d18635sm53733663c88.15.2026.12.24.21.44.31
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 21:44:32 -0800 (PST)
From: Chakravarthy Arisetty <arisetty@gmail.com>
X-Google-Original-From: Chakravarthy Arisetty <carisett@akamai.com>
To: qemu-devel@nongnu.org
Cc: stefanb@linux.vnet.ibm.com, armbru@redhat.com, eblake@redhat.com,
 Chakravarthy Arisetty <carisett@akamai.com>
Subject: [PATCH v2 1/2] tpm: Add query-tpm-health QMP command
Date: Thu, 24 Dec 2026 21:44:22 -0800
Message-ID: <20261225054423.7316-2-carisett@akamai.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225054423.7316-1-carisett@akamai.com>
References: <20261225054423.7316-1-carisett@akamai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122e;
 envelope-from=arisetty@gmail.com; helo=mail-dl1-x122e.google.com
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

Add a query-tpm-health QMP command and a TPMBackendClass->get_health()
callback so management layers can query TPM backend peer liveness and
in-flight command duration on demand, without a background polling timer.

Mark the command 'allow-oob': true because a stalled TPM backend blocks
the main loop (BQL) while handling a request, preventing regular QMP
commands from executing during the very hang this command is meant to
diagnose.

AI-used-for: code
Signed-off-by: Chakravarthy Arisetty <carisett@akamai.com>
---
 backends/tpm/tpm_backend.c   |  9 +++++++++
 include/system/tpm_backend.h |  5 +++++
 qapi/tpm.json                | 37 ++++++++++++++++++++++++++++++++++++
 system/tpm.c                 | 16 ++++++++++++++++
 4 files changed, 67 insertions(+)

diff --git a/backends/tpm/tpm_backend.c b/backends/tpm/tpm_backend.c
index 8cf80043ac..61cdaa66a0 100644
--- a/backends/tpm/tpm_backend.c
+++ b/backends/tpm/tpm_backend.c
@@ -204,3 +204,12 @@ static void register_types(void)
 }
 
 type_init(register_types);
+
+void tpm_backend_get_health(TPMBackend *tb, TPMHealthInfo *info)
+{
+    TPMBackendClass *k = TPM_BACKEND_GET_CLASS(tb);
+
+    if (k->get_health) {
+        k->get_health(tb, info);
+    }
+}
diff --git a/include/system/tpm_backend.h b/include/system/tpm_backend.h
index 01b11f629c..d6ba1dfe34 100644
--- a/include/system/tpm_backend.h
+++ b/include/system/tpm_backend.h
@@ -17,6 +17,7 @@
 #include "qemu/option.h"
 #include "system/tpm.h"
 #include "qapi/error.h"
+#include "qapi/qapi-types-tpm.h"
 
 #ifdef CONFIG_TPM
 
@@ -80,6 +81,8 @@ struct TPMBackendClass {
     TpmTypeOptions *(*get_tpm_options)(TPMBackend *t);
 
     void (*handle_request)(TPMBackend *s, TPMBackendCmd *cmd, Error **errp);
+
+    void (*get_health)(TPMBackend *tb, TPMHealthInfo *info);
 };
 
 /**
@@ -211,6 +214,8 @@ TPMInfo *tpm_backend_query_tpm(TPMBackend *s);
 
 TPMBackend *qemu_find_tpm_be(const char *id);
 
+void tpm_backend_get_health(TPMBackend *tb, TPMHealthInfo *info);
+
 #endif /* CONFIG_TPM */
 
 #endif /* TPM_BACKEND_H */
diff --git a/qapi/tpm.json b/qapi/tpm.json
index 6d94be656a..36a52e150f 100644
--- a/qapi/tpm.json
+++ b/qapi/tpm.json
@@ -177,3 +177,40 @@
 ##
 { 'command': 'query-tpm', 'returns': ['TPMInfo'],
   'if': 'CONFIG_TPM' }
+
+##
+# @TPMHealthInfo:
+#
+# Health and activity information for a TPM backend.
+#
+# @id: The TPM backend ID (e.g., "tpm0").
+#
+# @alive: Whether the peer emulator process is alive, checked via
+#     kill(pid, 0).  Omitted if the peer PID is unavailable (for
+#     example, non-emulator backends or non-Linux hosts).
+#
+# @in-flight-ms: How long the current TPM command has been executing,
+#     in milliseconds.  Omitted if no command is currently in flight.
+#
+# Since: 12.0
+##
+{ 'struct': 'TPMHealthInfo',
+  'data': { 'id': 'str',
+            '*alive': 'bool',
+            '*in-flight-ms': 'int' },
+  'if': 'CONFIG_TPM' }
+
+##
+# @query-tpm-health:
+#
+# Return health and in-flight command status for all configured TPM
+# backends.
+#
+# Returns: A list of @TPMHealthInfo objects.
+#
+# Since: 12.0
+##
+{ 'command': 'query-tpm-health',
+  'returns': ['TPMHealthInfo'],
+  'allow-oob': true,
+  'if': 'CONFIG_TPM' }
diff --git a/system/tpm.c b/system/tpm.c
index 903b29c043..bcb2bf8cb5 100644
--- a/system/tpm.c
+++ b/system/tpm.c
@@ -238,3 +238,19 @@ TpmModelList *qmp_query_tpm_models(Error **errp)
 
     return head;
 }
+
+TPMHealthInfoList *qmp_query_tpm_health(Error **errp)
+{
+    TPMBackend *drv;
+    TPMHealthInfoList *head = NULL, **tail = &head;
+
+    QLIST_FOREACH(drv, &tpm_backends, list) {
+        TPMHealthInfo *info = g_new0(TPMHealthInfo, 1);
+
+        info->id = g_strdup(drv->id);
+        tpm_backend_get_health(drv, info);
+        QAPI_LIST_APPEND(tail, info);
+    }
+
+    return head;
+}
-- 
2.50.1 (Apple Git-155)


