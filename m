Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13114606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 03:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLfnbvhb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xikpw-0000Nd-Nm; Tue, 29 Dec 2026 22:58:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikpv-0000Mf-3D
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:51 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikpt-0003c0-9e
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:50 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1b7839816d1so9419578c88.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 19:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798603128; x=1799207928; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iIWtyt8aT4FIPMxTyAuUSRrT0YnEZa9kUS/YPTVG7sc=;
 b=hLfnbvhbpFandC3eV40ukjJtGrKgRZMK/H9m+KZzZUJ8IHwvH+9+5nzpThVZQctwTy
 GQRLDtx4rU68lJ6VJW8lr31L2Z8EyD7llcThV9Mmv3cigrSqPNRbP8DGIW9JBijm934p
 aXPZb8Wdz3DlHm1HNCoLNjR4Yru8AvHhkj0wL81lCLGMLhkD7/242AjuGfl79X2g30GH
 X96NmAAoGRp7DvFoLvlqAXGxXDlwpNFosUXk1iV2BOTJ0C+Tn79bDaka9BitRph6BdQB
 JF42WAL2iUge19vB42NWP4tTac/1JOucTQePx9ZJEtmj4gL0k0Ws6bVzMJBC73LgpO+h
 bGjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798603128; x=1799207928;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iIWtyt8aT4FIPMxTyAuUSRrT0YnEZa9kUS/YPTVG7sc=;
 b=kTuUlVyWxyIP+pNzlYNnEZvoIbcI+x9oEmO8k+d5xjCPogw9GWnrdook1d6MZRGEvq
 eGEuYOkM9in2Bzo7fOKHszWiB40gKbLi7q9K/v1TJHhgUUvt3ffcJ1ut/N0pKOdQg4Hj
 w/WKwGMcfxxfFdd4lAw84Y7iu5ZKHONiAoOLBp5seAhpj8HNpAIWqkFNdJXuojqL4AMg
 B9k50lxXzQEUEbff1hNNbzfVcgs0WwMz20JTz4WDeTlNY4AhfskYhtFxice6bbytLlo6
 Fb71X+/eUs+3tlbKS5ZSg1XWOtY/IwdcrWsvhtgHX8oqSejVPJnvXh+niSl+Pl8pzo2V
 fYbA==
X-Gm-Message-State: AB4q+uHDx7k6CxlK5Lc0LX5KLnbMbnEIXc3YDVnbqs/Z6JoRypigxDS0
 OKcUPgx+Zsr/w08d3ygTekwbnX9QhiIzUs3cMDpMgScXCKadTwLs1CkhIgvS+w==
X-Gm-Gg: AZFdTZdU8mqLpC5xVshcvo1Wt2F+O6v7qiuP24HKqa05m8pdznjDhLugP7XgNHf+K+e
 0WZjG+a1IuDY7FUztQHV0kF3bRVc6FnxF1GnYptrEkU+7pz84nF+Rq2E7TtyNRIWiuLku3A1wHb
 oRRxrHajE3RMexWNv5hFcVGPd7DvSc+7JadU3+b5GOtmzbpOyBOOgbZF2Q5ZPq3RwkTolcXRxUf
 aMEq+9rMbeRmxVHUG9NRlZXVPnbUBZElzS3gWe9GOd9dCP3OyZUfm88UDl5yqzAnC4DABBaF331
 J9Spn8DFiEgS7DOE8f6lCjIsbfB3PeWJcMhxy4Le4q+lcv5NzMqcE/KRU4kF831lMXbg85qfKhF
 DX4qpMv5F9uXBa6Xyj+o5j2vMzqdrUXM0ih4B0gjrOVTn+7ZUEfn7kVCbupoRAUyPjo6ED2+BQh
 eZNtuYlLlwpu0lw+942bVMjid2LSPSHxgOpWJW8l9GlxczOirlFSQo2H2DcA9oXiz8mwDYoWYy9
 g/HrfYbtAwllPt6clmVoyb4AWYuXsDRGAqhrAS25FT+w8Uho2JO/Xr8RvIZ/ig693rl069asBbD
 ceAVg2M6/gVfDvE38/arRoITYA2kGG/vTVV6425tb5CrWeSMSJkHsRaHP57ndJYsJKbhLZ/WBOJ
 bWXgq+c2reKIxjWEQLq1qnNLPRoHifHu/0+9lcu6jON8/twDbPNVFUGNo538=
X-Received: by 2002:a05:7023:e46:10b0:1b6:b42:34eb with SMTP id
 a92af1059eb24-1c9b8c29d6emr25896330c88.20.1798603127534; 
 Tue, 29 Dec 2026 19:58:47 -0800 (PST)
Received: from octofox.hsd1.ca.comcast.net
 ([2601:647:4d7e:c9e0:7e96:f111:eed0:93b1])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm92819138c88.12.2026.12.29.19.58.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 19:58:47 -0800 (PST)
From: Max Filippov <jcmvbkbc@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Max Filippov <jcmvbkbc@gmail.com>
Subject: [PATCH 2/5] target/xtensa: constify XtensaOpcodeOps
Date: Tue, 29 Dec 2026 19:58:13 -0800
Message-ID: <20261230035817.4057284-3-jcmvbkbc@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
References: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=jcmvbkbc@gmail.com; helo=mail-dl1-x122b.google.com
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

Constify users of XtensaOpcodeOps pointers: there's nothing in these
structures that the users may need to change.

Signed-off-by: Max Filippov <jcmvbkbc@gmail.com>
---
 target/xtensa/cpu.h       | 2 +-
 target/xtensa/helper.c    | 4 ++--
 target/xtensa/translate.c | 6 +++---
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/target/xtensa/cpu.h b/target/xtensa/cpu.h
index 3440c27862b0..3baf9febd82d 100644
--- a/target/xtensa/cpu.h
+++ b/target/xtensa/cpu.h
@@ -474,7 +474,7 @@ typedef struct XtensaConfig {
 
     void *isa_internal;
     xtensa_isa isa;
-    XtensaOpcodeOps **opcode_ops;
+    const XtensaOpcodeOps **opcode_ops;
     const XtensaOpcodeTranslators **opcode_translators;
     xtensa_regfile a_regfile;
     void ***regfile;
diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index 5a0e86551465..d951edac2741 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -103,7 +103,7 @@ static void init_libisa(XtensaConfig *config)
     opcodes = xtensa_isa_num_opcodes(config->isa);
     formats = xtensa_isa_num_formats(config->isa);
     regfiles = xtensa_isa_num_regfiles(config->isa);
-    config->opcode_ops = g_new(XtensaOpcodeOps *, opcodes);
+    config->opcode_ops = g_new(const XtensaOpcodeOps *, opcodes);
 
     for (i = 0; i < formats; ++i) {
         assert(xtensa_format_num_slots(config->isa, i) <= MAX_INSN_SLOTS);
@@ -111,7 +111,7 @@ static void init_libisa(XtensaConfig *config)
 
     for (i = 0; i < opcodes; ++i) {
         const char *opc_name = xtensa_opcode_name(config->isa, i);
-        XtensaOpcodeOps *ops = NULL;
+        const XtensaOpcodeOps *ops = NULL;
 
         assert(xtensa_opcode_num_operands(config->isa, i) <= MAX_OPCODE_ARGS);
         if (!config->opcode_translators) {
diff --git a/target/xtensa/translate.c b/target/xtensa/translate.c
index 686010acce75..f6e3141c71e2 100644
--- a/target/xtensa/translate.c
+++ b/target/xtensa/translate.c
@@ -594,7 +594,7 @@ struct opcode_arg_info {
 };
 
 struct slot_prop {
-    XtensaOpcodeOps *ops;
+    const XtensaOpcodeOps *ops;
     OpcodeArg arg[MAX_OPCODE_ARGS];
     struct opcode_arg_info in[MAX_OPCODE_ARGS];
     struct opcode_arg_info out[MAX_OPCODE_ARGS];
@@ -874,7 +874,7 @@ static void disas_xtensa_insn(CPUXtensaState *env, DisasContext *dc)
         xtensa_opcode opc;
         int opnd, vopnd, opnds;
         OpcodeArg *arg = slot_prop[slot].arg;
-        XtensaOpcodeOps *ops;
+        const XtensaOpcodeOps *ops;
 
         xtensa_format_get_slot(isa, fmt, slot, dc->insnbuf, dc->slotbuf);
         opc = xtensa_opcode_decode(isa, fmt, slot, dc->slotbuf);
@@ -1091,7 +1091,7 @@ static void disas_xtensa_insn(CPUXtensaState *env, DisasContext *dc)
 
     for (slot = 0; slot < slots; ++slot) {
         struct slot_prop *pslot = ordered[slot];
-        XtensaOpcodeOps *ops = pslot->ops;
+        const XtensaOpcodeOps *ops = pslot->ops;
 
         ops->translate(dc, pslot->arg, ops->par);
     }
-- 
2.47.3


