Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A62606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 04:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twA6AohI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xikpx-0000OI-Iq; Tue, 29 Dec 2026 22:58:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikpv-0000Mv-Pm
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:51 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikpt-0003iM-Re
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:51 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-1d854b2c2bbso1143726c88.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 19:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798603128; x=1799207928; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=y31rr3rZ+WjBItWddylbAX+1skJSa82KrfnnQLOovVg=;
 b=twA6AohISGnO8pVC3LMEVQfpUzdiStPqtzyiIu8Vlc1OPqCzGIKYU4SmZsHHwIKU+U
 gORNE6+/Nmemb3QdEi1z9WvhkAXA9dEwLjElNrkSUc6DTNOiaYCcLDUZhkln+u+RWUYp
 uf7kuw/Mco0QfKpWtxKGF2ao+bKlhJ4kIjmiOj/90KDt5MApsARMzcBEipZXFmjIqaB5
 XqoKRAIUDz7+qeiGH3zxalw/x+komoB+fdwWY4BGbWH83f0cOIxUEtQK6e+Ihiy66ER6
 BGR6M3lvD8t/Hk5rj24qBT3XKZceq0ZwtHidvyQk5vRZr10bA40vFElRdDZOWZDPWmLQ
 Vz+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798603128; x=1799207928;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y31rr3rZ+WjBItWddylbAX+1skJSa82KrfnnQLOovVg=;
 b=1zZy2SS8VT3ZPnkK68z7jzwMh++8R2RiSG2byFTP/t6memUHCTCab/tF1xsEriGYMJ
 6kfypWpBn4hAG5J6PjFdC2DVS3p+EOL3tRjlFuXeDQpk6nujkB0E3pg/T2Mq4oNjbKOV
 rCf8tOLFDck6OZKt6zJLjAA99RUxMBkV+WBVWfhS5JatCD7An5eDHd3quKHIVEWgOOi3
 TFk9XX56qc5HBGrUcig/V493PO62UBrKTeoGMs36uIWU32lQaZLUYgWtUpAj2Y5jfyCr
 6kl/XT765oDcuw6kJwDeVTcx6FzomsvBaooVOgczRmga43Rvae8FMpQAOhJH0Z+XqzcT
 CY8A==
X-Gm-Message-State: AB4q+uFxAPIvtxEO+/YvuowTCQCMP/swTm3dMDtIIfPSSKgNjWPjTvHx
 oV70+huM9q/NUA9gKYT4oP6ar2Zgoksf1WnkWIDZk8pjhudsap/nIxloRD11bg==
X-Gm-Gg: AZFdTZfmDGEyoJs5/FDlxH7AdQf+yeYXfCpMZzGaf2ucHJqyl31I1owQ2xTs6/GGADS
 UlhBAvTeJHz7JAtIT4DEeUb+MmDKwuGYQ8xZckbDkH1mPSS5uWUsdVhpy0qXj4oAyQpasB1QlDf
 /kDzTYxbDeyLxCKpL8YpEnE802p3HAsEncKxxjUsDJ4f6DVog30JWn2Lh3BkXvdDm6K1rPYZyXk
 dUTdTCAVdwNYx4kFJ/E95R8rTz2MTsonW95eba60y3hyWYAk9idfQYvTnIE+TChia2Wd96z1+NM
 I7LLeofsknYcvlgDQRXdECHdX5CZGsgCDL+mEgdbLnOSJGf4FpBqI7TKATxYTIR8G4pEN+R/VRn
 XPjWNaAVmA7INlBK+yhvBc63xjwpLE6ZKLfLb21SDhV0q1hwCQWVIQjJ4IFH4VZ1cOMwdOlMouJ
 HYucLisz8cPGfd7PmC2vOM1s7/GeoQAALA2SIjWSU/F4E87i7KQWNTTnWi+18DJ2V5GyCGGGLGb
 o8sY6wJwNioC1oebrDy0CgdWkGlk+owHfhMbDqqfSJLzdldCS+AWnjUSoo2lwSSzTSjygWR5TmB
 BuRnG03awcb2oT1ZvH6RdDbYjcN8h1PmsXPrWbkvPKLsa5lduWGNspVaUtTMpfaB3BkhSdkrG8T
 oe7R+yfhuNa0oki6rehajkudN2AfpDkbOf3cwtZD3QCZpxzgEmEqMF8JopPM=
X-Received: by 2002:a05:7022:28b:10b0:1b2:6b17:28e6 with SMTP id
 a92af1059eb24-1c9bb0c06d6mr26483734c88.9.1798603128293; 
 Tue, 29 Dec 2026 19:58:48 -0800 (PST)
Received: from octofox.hsd1.ca.comcast.net
 ([2601:647:4d7e:c9e0:7e96:f111:eed0:93b1])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm92819138c88.12.2026.12.29.19.58.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 19:58:47 -0800 (PST)
From: Max Filippov <jcmvbkbc@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Max Filippov <jcmvbkbc@gmail.com>,
 qemu-stable@nongnu.org
Subject: [PATCH 3/5] target/xtensa: add prototype to the XtensaOpcodeOps
Date: Tue, 29 Dec 2026 19:58:14 -0800
Message-ID: <20261230035817.4057284-4-jcmvbkbc@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
References: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1234;
 envelope-from=jcmvbkbc@gmail.com; helo=mail-dl1-x1234.google.com
X-Spam_score_int: 0
X-Spam_score: 0.0
X-Spam_bar: /
X-Spam_report: (0.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FROM_LOCAL_NOVOWEL=0.5, HK_RANDOM_ENVFROM=0.6, HK_RANDOM_FROM=0.999,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a field to the XtensaOpcodeOps that describes how args are used by
the translator. At translator association time verify that core
configuration actually provides the required registers, and if not,
instead associate the opcode with a translator that outputs a diagnostic
message and throws an exception.

Add prototypes for the rer and wer opcodes that are known to have no
operands in some configurations.

Don't fix the configuration, because it's generated from the CPU TIE
description, and missing operands mean that there are no operands in
that definition and in the CPU itself as a result.

Cc: qemu-stable@nongnu.org
Reported-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Max Filippov <jcmvbkbc@gmail.com>
---
 target/xtensa/cpu.h       |  6 ++++++
 target/xtensa/helper.c    | 26 ++++++++++++++++++++++++++
 target/xtensa/translate.c | 16 ++++++++++++++++
 3 files changed, 48 insertions(+)

diff --git a/target/xtensa/cpu.h b/target/xtensa/cpu.h
index 3baf9febd82d..a5e56c007fd3 100644
--- a/target/xtensa/cpu.h
+++ b/target/xtensa/cpu.h
@@ -410,6 +410,11 @@ enum {
 
 typedef struct XtensaOpcodeOps {
     const void *name;
+    /*
+     * How opcode operands are used by the translator:
+     * 'i', 'o', 'm' or '_' if unused
+     */
+    const char *prototype;
     XtensaOpcodeOp translate;
     XtensaOpcodeUintTest test_exceptions;
     XtensaOpcodeUintTest test_overflow;
@@ -426,6 +431,7 @@ typedef struct XtensaOpcodeTranslators {
 extern const XtensaOpcodeTranslators xtensa_core_opcodes;
 extern const XtensaOpcodeTranslators xtensa_fpu2000_opcodes;
 extern const XtensaOpcodeTranslators xtensa_fpu_opcodes;
+extern const XtensaOpcodeOps xtensa_ill_args;
 
 typedef struct XtensaConfig {
     const char *name;
diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index d951edac2741..ea59fb319c20 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -129,6 +129,32 @@ static void init_libisa(XtensaConfig *config)
                     config->name, opc_name);
         }
 #endif
+        if (ops) {
+            const char *prototype = ops->prototype;
+            int opnd, opnds;
+
+            opnds = xtensa_opcode_num_operands(config->isa, i);
+            for (opnd = 0; prototype && *prototype && opnd < opnds; ++opnd) {
+                if (xtensa_operand_is_register(config->isa, i, opnd) &&
+                    xtensa_operand_is_visible(config->isa, i, opnd)) {
+                    char inout = xtensa_operand_inout(config->isa, i, opnd);
+                    char use = *prototype;
+
+                    if (!(inout == 'm' || use == '_' || use == inout)) {
+                        break;
+                    }
+                    ++prototype;
+                }
+            }
+            if (prototype && *prototype) {
+#ifdef DEBUG
+                fprintf(stderr,
+                        "opcode translator register operands don't match for %s's opcode '%s'\n",
+                        config->name, opc_name);
+#endif
+                ops = &xtensa_ill_args;
+            }
+        }
         config->opcode_ops[i] = ops;
     }
     config->a_regfile = xtensa_regfile_lookup(config->isa, "AR");
diff --git a/target/xtensa/translate.c b/target/xtensa/translate.c
index f6e3141c71e2..f45c8d61b33e 100644
--- a/target/xtensa/translate.c
+++ b/target/xtensa/translate.c
@@ -2700,6 +2700,20 @@ gen_translate_xsr(windowstart)
 
 #undef gen_translate_xsr
 
+static uint32_t test_exceptions_args_mismatch(DisasContext *dc,
+                                              const OpcodeArg arg[],
+                                              const uint32_t par[])
+{
+    qemu_log_mask(LOG_GUEST_ERROR,
+                  "Opcode register operands don't match translator expectations (pc = %08x)\n",
+                  dc->pc);
+    return XTENSA_OP_ILL;
+}
+
+const XtensaOpcodeOps xtensa_ill_args = {
+    .test_exceptions = test_exceptions_args_mismatch,
+};
+
 static const XtensaOpcodeOps core_ops[] = {
     {
         .name = "abs",
@@ -3650,6 +3664,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_DIVIDE_BY_ZERO,
     }, {
         .name = "rer",
+        .prototype = "oi",
         .translate = translate_rer,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
@@ -4622,6 +4637,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wer",
+        .prototype = "ii",
         .translate = translate_wer,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
-- 
2.47.3


