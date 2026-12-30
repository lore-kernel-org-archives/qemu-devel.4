Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002A5606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 03:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8NcHP27
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xikq4-0000Po-3v; Tue, 29 Dec 2026 22:59:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikq1-0000PT-Gd
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:57 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikpv-0003y8-MH
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:57 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so5354083c88.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 19:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798603130; x=1799207930; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EI4+9uoxAA1suvAWQ1srm56Y8Qql9utbqT9B3A/cVtY=;
 b=G8NcHP27Ed0RvsdFSsHRuRSncK9p7qqk7GUfHi0yCyIln81B/LHFoC24YA16icfKnN
 OiGgkA5AWxUAs09OEwNRv3AsONL08owG2pMzuaZOE62FV8dwIA1VFdGG05GDC/AkhC/I
 0Q+dOVv7H1jiUsuk5K2MMyPQAiSarpmnLRxXvoY8gFKAuA1XoS24LQ1ALh78PNH+0tXf
 mO5hXppdHu4GbFESTIQWpejnFDLYWMlRrhlI60xngHZRVL6KaPY88Shfi3l4FM1hkIt9
 V0ePBOiciXo8Td+MYeMvr0zwzY96pYOV6oevaHyHKyKZNjPy2Cblc4CLM8lfqIopKwKj
 P+lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798603130; x=1799207930;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EI4+9uoxAA1suvAWQ1srm56Y8Qql9utbqT9B3A/cVtY=;
 b=arBpguFDBtXKpguvPKharlt2CRFAVuoxy2C0LD51y+qrHAFoHdo4bVYr+ojsRHc7+u
 O3cQSH7ekHp+wzfBO1XhBEkA1wFLqtzw26ObKp4+LO5gOiWz5kjsnF6A2mkCmpc4Fy6/
 GO+UR41kuT/zxpENqcBHAryy1l8s3dXkCqkWzMxhufS6eUA+ZYIyEku0HQEtcOxfB2DF
 hhO4QDsyvDqfaPUcxaPaUjSrvJl2S7P/VJmFnMjPkkYOzyYBwn0+i4jiaDPgI3yJZE8T
 Y1txgq/kvfY2TYh9ID4U4b7gAE221+r4XBP9yhQMPlYFP7rZ9BZ0imJlSC/Q4eHDL+kL
 Ersw==
X-Gm-Message-State: AB4q+uFBC0j8BgSiBLTup3RYOUAxGpzoZbAc22kcEv0Lkb7TtTFHDmlQ
 uUZmWP9Qy7tG5KJwt4NBrIyfRqMYfm2ghNXtlXAuK08/Vt2NPV6xfYfUSFGlpw==
X-Gm-Gg: AZFdTZc3+LK5lnvlRIXN2c4YyK3BwRtk7sNlzwTU4QT5Jbx6Km5zD85X97vAQY/6wwB
 QARvn0ErIjgwU1OlWcW3/dbzMkyezqHI0dYdIlSPRTuNNGoiiwHFQEPbPslOgFCW9VNMeiivEcs
 JQD0b4LrWhj6fvS7GS75woq+j8/Vad2MwnOO/sxDKiEytmYL4vMKUnyMJWndicNx61KvOd3wE+D
 6Q+UJ7WShTha3afUEBUFYBzz8Rs/Ftfnxobft0cqnvQIJAdfbLM45Cqql8seDAURwygvMzpUbX+
 BEQgyTwKseREpYNXeTGEYsh1zzq021sWX02ACmGppLeH4HSBMUAF5c5Dwpg8c/SJVedOlgm3UIc
 5PGORoYfWg61cOU7TjOiAR7L9NpBGlaHAvE6B7nY6VUO9t2KaoaH9YdkHM5XcGYfosT47qsQNS3
 qsec5mQ99mspR5PBEzZzwAHvjAb7NmWk3o1IaDUMXYQG4CEGFtJTyZMI9v4TN8iKbKQPkzo9/zd
 8sF74HPSP5x+Eet6NSm2lNohru+GM35+EJXPcKGMHwwZA/8rbJAilRc9MXqssFBYlEjkbjgetCt
 yeWP5534e/SauqjMqPbFj4yvUQI0vRF5U36Mjw6IlsXOMBGhBc/7t/OAf0JrUQ5XlDzJ19JFAnI
 vLWUrI4/mtBrvPmCZZ5/aK6AXwHqxRid4JyfFQUATTIARtnLB408iVB+LeUs=
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id
 a92af1059eb24-1c9b80913b4mr23775263c88.13.1798603129270; 
 Tue, 29 Dec 2026 19:58:49 -0800 (PST)
Received: from octofox.hsd1.ca.comcast.net
 ([2601:647:4d7e:c9e0:7e96:f111:eed0:93b1])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm92819138c88.12.2026.12.29.19.58.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 19:58:48 -0800 (PST)
From: Max Filippov <jcmvbkbc@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Max Filippov <jcmvbkbc@gmail.com>
Subject: [PATCH 4/5] target/xtensa: add prototypes for all defined opcodes
Date: Tue, 29 Dec 2026 19:58:15 -0800
Message-ID: <20261230035817.4057284-5-jcmvbkbc@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
References: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Add prototoypes for all opcodes that use register operands.

Signed-off-by: Max Filippov <jcmvbkbc@gmail.com>
---
 target/xtensa/translate.c | 606 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 606 insertions(+)

diff --git a/target/xtensa/translate.c b/target/xtensa/translate.c
index f45c8d61b33e..b9a68e4a5b3c 100644
--- a/target/xtensa/translate.c
+++ b/target/xtensa/translate.c
@@ -2717,65 +2717,80 @@ const XtensaOpcodeOps xtensa_ill_args = {
 static const XtensaOpcodeOps core_ops[] = {
     {
         .name = "abs",
+        .prototype = "oi",
         .translate = translate_abs,
     }, {
         .name = (const char * const[]) {
             "add", "add.n", NULL,
         },
+        .prototype = "oii",
         .translate = translate_add,
         .op_flags = XTENSA_OP_NAME_ARRAY,
     }, {
         .name = (const char * const[]) {
             "addi", "addi.n", NULL,
         },
+        .prototype = "oi",
         .translate = translate_addi,
         .op_flags = XTENSA_OP_NAME_ARRAY,
     }, {
         .name = "addmi",
+        .prototype = "oi",
         .translate = translate_addi,
     }, {
         .name = "addx2",
+        .prototype = "oii",
         .translate = translate_addx,
         .par = (const uint32_t[]){1},
     }, {
         .name = "addx4",
+        .prototype = "oii",
         .translate = translate_addx,
         .par = (const uint32_t[]){2},
     }, {
         .name = "addx8",
+        .prototype = "oii",
         .translate = translate_addx,
         .par = (const uint32_t[]){3},
     }, {
         .name = "all4",
+        .prototype = "oi",
         .translate = translate_all,
         .par = (const uint32_t[]){true, 4},
     }, {
         .name = "all8",
+        .prototype = "oi",
         .translate = translate_all,
         .par = (const uint32_t[]){true, 8},
     }, {
         .name = "and",
+        .prototype = "oii",
         .translate = translate_and,
     }, {
         .name = "andb",
+        .prototype = "oii",
         .translate = translate_boolean,
         .par = (const uint32_t[]){BOOLEAN_AND},
     }, {
         .name = "andbc",
+        .prototype = "oii",
         .translate = translate_boolean,
         .par = (const uint32_t[]){BOOLEAN_ANDC},
     }, {
         .name = "any4",
+        .prototype = "oi",
         .translate = translate_all,
         .par = (const uint32_t[]){false, 4},
     }, {
         .name = "any8",
+        .prototype = "oi",
         .translate = translate_all,
         .par = (const uint32_t[]){false, 8},
     }, {
         .name = (const char * const[]) {
             "ball", "ball.w15", "ball.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_ball,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2783,6 +2798,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bany", "bany.w15", "bany.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_bany,
         .par = (const uint32_t[]){TCG_COND_NE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2790,6 +2806,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bbc", "bbc.w15", "bbc.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_bb,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2797,6 +2814,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bbci", "bbci.w15", "bbci.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bbi,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2804,6 +2822,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bbs", "bbs.w15", "bbs.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_bb,
         .par = (const uint32_t[]){TCG_COND_NE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2811,6 +2830,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bbsi", "bbsi.w15", "bbsi.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bbi,
         .par = (const uint32_t[]){TCG_COND_NE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2818,6 +2838,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "beq", "beq.w15", "beq.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_b,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2825,6 +2846,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "beqi", "beqi.w15", "beqi.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bi,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2832,17 +2854,20 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "beqz", "beqz.n", "beqz.w15", "beqz.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bz,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .op_flags = XTENSA_OP_NAME_ARRAY,
     }, {
         .name = "bf",
+        .prototype = "i",
         .translate = translate_bp,
         .par = (const uint32_t[]){TCG_COND_EQ},
     }, {
         .name = (const char * const[]) {
             "bge", "bge.w15", "bge.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_b,
         .par = (const uint32_t[]){TCG_COND_GE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2850,6 +2875,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bgei", "bgei.w15", "bgei.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bi,
         .par = (const uint32_t[]){TCG_COND_GE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2857,6 +2883,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bgeu", "bgeu.w15", "bgeu.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_b,
         .par = (const uint32_t[]){TCG_COND_GEU},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2864,6 +2891,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bgeui", "bgeui.w15", "bgeui.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bi,
         .par = (const uint32_t[]){TCG_COND_GEU},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2871,6 +2899,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bgez", "bgez.w15", "bgez.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bz,
         .par = (const uint32_t[]){TCG_COND_GE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2878,6 +2907,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "blt", "blt.w15", "blt.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_b,
         .par = (const uint32_t[]){TCG_COND_LT},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2885,6 +2915,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "blti", "blti.w15", "blti.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bi,
         .par = (const uint32_t[]){TCG_COND_LT},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2892,6 +2923,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bltu", "bltu.w15", "bltu.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_b,
         .par = (const uint32_t[]){TCG_COND_LTU},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2899,6 +2931,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bltui", "bltui.w15", "bltui.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bi,
         .par = (const uint32_t[]){TCG_COND_LTU},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2906,6 +2939,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bltz", "bltz.w15", "bltz.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bz,
         .par = (const uint32_t[]){TCG_COND_LT},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2913,6 +2947,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bnall", "bnall.w15", "bnall.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_ball,
         .par = (const uint32_t[]){TCG_COND_NE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2920,6 +2955,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bne", "bne.w15", "bne.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_b,
         .par = (const uint32_t[]){TCG_COND_NE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2927,6 +2963,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bnei", "bnei.w15", "bnei.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bi,
         .par = (const uint32_t[]){TCG_COND_NE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2934,6 +2971,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bnez", "bnez.n", "bnez.w15", "bnez.w18", NULL,
         },
+        .prototype = "i",
         .translate = translate_bz,
         .par = (const uint32_t[]){TCG_COND_NE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2941,6 +2979,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "bnone", "bnone.w15", "bnone.w18", NULL,
         },
+        .prototype = "ii",
         .translate = translate_bany,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -2956,6 +2995,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_DEBUG_BREAK,
     }, {
         .name = "bt",
+        .prototype = "i",
         .translate = translate_bp,
         .par = (const uint32_t[]){TCG_COND_NE},
     }, {
@@ -2975,21 +3015,26 @@ static const XtensaOpcodeOps core_ops[] = {
         .par = (const uint32_t[]){2},
     }, {
         .name = "callx0",
+        .prototype = "i",
         .translate = translate_callx0,
     }, {
         .name = "callx12",
+        .prototype = "i",
         .translate = translate_callxw,
         .par = (const uint32_t[]){3},
     }, {
         .name = "callx4",
+        .prototype = "i",
         .translate = translate_callxw,
         .par = (const uint32_t[]){1},
     }, {
         .name = "callx8",
+        .prototype = "i",
         .translate = translate_callxw,
         .par = (const uint32_t[]){2},
     }, {
         .name = "clamps",
+        .prototype = "oi",
         .translate = translate_clamps,
     }, {
         .name = "clrb_expstate",
@@ -2999,12 +3044,15 @@ static const XtensaOpcodeOps core_ops[] = {
         .translate = translate_clrex,
     }, {
         .name = "const16",
+        .prototype = "m",
         .translate = translate_const16,
     }, {
         .name = "depbits",
+        .prototype = "im",
         .translate = translate_depbits,
     }, {
         .name = "dhi",
+        .prototype = "i",
         .translate = translate_dcache,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
@@ -3012,16 +3060,19 @@ static const XtensaOpcodeOps core_ops[] = {
         .translate = translate_nop,
     }, {
         .name = "dhu",
+        .prototype = "i",
         .translate = translate_dcache,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "dhwb",
+        .prototype = "i",
         .translate = translate_dcache,
     }, {
         .name = "dhwb.b",
         .translate = translate_nop,
     }, {
         .name = "dhwbi",
+        .prototype = "i",
         .translate = translate_dcache,
     }, {
         .name = "dhwbi.b",
@@ -3044,10 +3095,12 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "diwbui.p",
+        .prototype = "m",
         .translate = translate_diwbuip,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "dpfl",
+        .prototype = "i",
         .translate = translate_dcache,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
@@ -3098,12 +3151,14 @@ static const XtensaOpcodeOps core_ops[] = {
         .translate = translate_nop,
     }, {
         .name = "extui",
+        .prototype = "oi",
         .translate = translate_extui,
     }, {
         .name = "extw",
         .translate = translate_memw,
     }, {
         .name = "getex",
+        .prototype = "m",
         .translate = translate_getex,
     }, {
         .name = "hwwdtlba",
@@ -3113,14 +3168,17 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "idtlb",
+        .prototype = "i",
         .translate = translate_itlb,
         .par = (const uint32_t[]){true},
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "ihi",
+        .prototype = "i",
         .translate = translate_icache,
     }, {
         .name = "ihu",
+        .prototype = "i",
         .translate = translate_icache,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
@@ -3129,6 +3187,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "iitlb",
+        .prototype = "i",
         .translate = translate_itlb,
         .par = (const uint32_t[]){false},
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
@@ -3146,6 +3205,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .translate = translate_nop,
     }, {
         .name = "ipfl",
+        .prototype = "i",
         .translate = translate_icache,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
@@ -3156,48 +3216,58 @@ static const XtensaOpcodeOps core_ops[] = {
         .translate = translate_j,
     }, {
         .name = "jx",
+        .prototype = "i",
         .translate = translate_jx,
     }, {
         .name = "l16si",
+        .prototype = "oi",
         .translate = translate_ldst,
         .par = (const uint32_t[]){MO_TESW, false, false},
         .op_flags = XTENSA_OP_LOAD,
     }, {
         .name = "l16ui",
+        .prototype = "oi",
         .translate = translate_ldst,
         .par = (const uint32_t[]){MO_TEUW, false, false},
         .op_flags = XTENSA_OP_LOAD,
     }, {
         .name = "l32ai",
+        .prototype = "oi",
         .translate = translate_ldst,
         .par = (const uint32_t[]){MO_TEUL | MO_ALIGN, true, false},
         .op_flags = XTENSA_OP_LOAD,
     }, {
         .name = "l32e",
+        .prototype = "oi",
         .translate = translate_l32e,
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_LOAD,
     }, {
         .name = "l32ex",
+        .prototype = "oi",
         .translate = translate_l32ex,
         .op_flags = XTENSA_OP_LOAD,
     }, {
         .name = (const char * const[]) {
             "l32i", "l32i.n", NULL,
         },
+        .prototype = "oi",
         .translate = translate_ldst,
         .par = (const uint32_t[]){MO_TEUL, false, false},
         .op_flags = XTENSA_OP_NAME_ARRAY | XTENSA_OP_LOAD,
     }, {
         .name = "l32r",
+        .prototype = "o",
         .translate = translate_l32r,
         .op_flags = XTENSA_OP_LOAD,
     }, {
         .name = "l8ui",
+        .prototype = "oi",
         .translate = translate_ldst,
         .par = (const uint32_t[]){MO_UB, false, false},
         .op_flags = XTENSA_OP_LOAD,
     }, {
         .name = "ldct",
+        .prototype = "oi",
         .translate = translate_lct,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
@@ -3207,11 +3277,15 @@ static const XtensaOpcodeOps core_ops[] = {
     }, {
         .name = "lddec",
         .translate = translate_mac16,
+        .prototype = "_m",
+        /* arg0 is hardwired to the MR register file */
         .par = (const uint32_t[]){MAC16_NONE, 0, -4},
         .op_flags = XTENSA_OP_LOAD,
     }, {
         .name = "ldinc",
         .translate = translate_mac16,
+        .prototype = "_m",
+        /* arg0 is hardwired to the MR register file */
         .par = (const uint32_t[]){MAC16_NONE, 0, 4},
         .op_flags = XTENSA_OP_LOAD,
     }, {
@@ -3219,6 +3293,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "lict",
+        .prototype = "oi",
         .translate = translate_lct,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
@@ -3229,6 +3304,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "loop", "loop.w15", NULL,
         },
+        .prototype = "i",
         .translate = translate_loop,
         .par = (const uint32_t[]){TCG_COND_NEVER},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -3236,6 +3312,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "loopgtz", "loopgtz.w15", NULL,
         },
+        .prototype = "i",
         .translate = translate_loop,
         .par = (const uint32_t[]){TCG_COND_GT},
         .op_flags = XTENSA_OP_NAME_ARRAY,
@@ -3243,341 +3320,426 @@ static const XtensaOpcodeOps core_ops[] = {
         .name = (const char * const[]) {
             "loopnez", "loopnez.w15", NULL,
         },
+        .prototype = "i",
         .translate = translate_loop,
         .par = (const uint32_t[]){TCG_COND_NE},
         .op_flags = XTENSA_OP_NAME_ARRAY,
     }, {
         .name = "max",
+        .prototype = "oii",
         .translate = translate_smax,
     }, {
         .name = "maxu",
+        .prototype = "oii",
         .translate = translate_umax,
     }, {
         .name = "memw",
         .translate = translate_memw,
     }, {
         .name = "min",
+        .prototype = "oii",
         .translate = translate_smin,
     }, {
         .name = "minu",
+        .prototype = "oii",
         .translate = translate_umin,
     }, {
         .name = (const char * const[]) {
             "mov", "mov.n", NULL,
         },
+        .prototype = "oi",
         .translate = translate_mov,
         .op_flags = XTENSA_OP_NAME_ARRAY,
     }, {
         .name = "moveqz",
+        .prototype = "mii",
         .translate = translate_movcond,
         .par = (const uint32_t[]){TCG_COND_EQ},
     }, {
         .name = "movf",
+        .prototype = "mii",
         .translate = translate_movp,
         .par = (const uint32_t[]){TCG_COND_EQ},
     }, {
         .name = "movgez",
+        .prototype = "mii",
         .translate = translate_movcond,
         .par = (const uint32_t[]){TCG_COND_GE},
     }, {
         .name = "movi",
+        .prototype = "o",
         .translate = translate_movi,
     }, {
         .name = "movi.n",
+        .prototype = "o",
         .translate = translate_movi,
     }, {
         .name = "movltz",
+        .prototype = "mii",
         .translate = translate_movcond,
         .par = (const uint32_t[]){TCG_COND_LT},
     }, {
         .name = "movnez",
+        .prototype = "mii",
         .translate = translate_movcond,
         .par = (const uint32_t[]){TCG_COND_NE},
     }, {
         .name = "movsp",
+        .prototype = "oi",
         .translate = translate_movsp,
         .op_flags = XTENSA_OP_ALLOCA,
     }, {
         .name = "movt",
+        .prototype = "mii",
         .translate = translate_movp,
         .par = (const uint32_t[]){TCG_COND_NE},
     }, {
         .name = "mul.aa.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_HH, 0},
     }, {
         .name = "mul.aa.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_HL, 0},
     }, {
         .name = "mul.aa.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_LH, 0},
     }, {
         .name = "mul.aa.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_LL, 0},
     }, {
         .name = "mul.ad.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_HH, 0},
     }, {
         .name = "mul.ad.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_HL, 0},
     }, {
         .name = "mul.ad.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_LH, 0},
     }, {
         .name = "mul.ad.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_LL, 0},
     }, {
         .name = "mul.da.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_HH, 0},
     }, {
         .name = "mul.da.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_HL, 0},
     }, {
         .name = "mul.da.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_LH, 0},
     }, {
         .name = "mul.da.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_LL, 0},
     }, {
         .name = "mul.dd.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_HH, 0},
     }, {
         .name = "mul.dd.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_HL, 0},
     }, {
         .name = "mul.dd.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_LH, 0},
     }, {
         .name = "mul.dd.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MUL, MAC16_LL, 0},
     }, {
         .name = "mul16s",
+        .prototype = "oii",
         .translate = translate_mul16,
         .par = (const uint32_t[]){true},
     }, {
         .name = "mul16u",
+        .prototype = "oii",
         .translate = translate_mul16,
         .par = (const uint32_t[]){false},
     }, {
         .name = "mula.aa.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HH, 0},
     }, {
         .name = "mula.aa.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HL, 0},
     }, {
         .name = "mula.aa.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LH, 0},
     }, {
         .name = "mula.aa.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LL, 0},
     }, {
         .name = "mula.ad.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HH, 0},
     }, {
         .name = "mula.ad.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HL, 0},
     }, {
         .name = "mula.ad.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LH, 0},
     }, {
         .name = "mula.ad.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LL, 0},
     }, {
         .name = "mula.da.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HH, 0},
     }, {
         .name = "mula.da.hh.lddec",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HH, -4},
     }, {
         .name = "mula.da.hh.ldinc",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HH, 4},
     }, {
         .name = "mula.da.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HL, 0},
     }, {
         .name = "mula.da.hl.lddec",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HL, -4},
     }, {
         .name = "mula.da.hl.ldinc",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HL, 4},
     }, {
         .name = "mula.da.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LH, 0},
     }, {
         .name = "mula.da.lh.lddec",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LH, -4},
     }, {
         .name = "mula.da.lh.ldinc",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LH, 4},
     }, {
         .name = "mula.da.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LL, 0},
     }, {
         .name = "mula.da.ll.lddec",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LL, -4},
     }, {
         .name = "mula.da.ll.ldinc",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LL, 4},
     }, {
         .name = "mula.dd.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HH, 0},
     }, {
         .name = "mula.dd.hh.lddec",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HH, -4},
     }, {
         .name = "mula.dd.hh.ldinc",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HH, 4},
     }, {
         .name = "mula.dd.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HL, 0},
     }, {
         .name = "mula.dd.hl.lddec",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HL, -4},
     }, {
         .name = "mula.dd.hl.ldinc",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_HL, 4},
     }, {
         .name = "mula.dd.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LH, 0},
     }, {
         .name = "mula.dd.lh.lddec",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LH, -4},
     }, {
         .name = "mula.dd.lh.ldinc",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LH, 4},
     }, {
         .name = "mula.dd.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LL, 0},
     }, {
         .name = "mula.dd.ll.lddec",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LL, -4},
     }, {
         .name = "mula.dd.ll.ldinc",
+        .prototype = "_mii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULA, MAC16_LL, 4},
     }, {
         .name = "mull",
+        .prototype = "oii",
         .translate = translate_mull,
     }, {
         .name = "muls.aa.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_HH, 0},
     }, {
         .name = "muls.aa.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_HL, 0},
     }, {
         .name = "muls.aa.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_LH, 0},
     }, {
         .name = "muls.aa.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_LL, 0},
     }, {
         .name = "muls.ad.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_HH, 0},
     }, {
         .name = "muls.ad.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_HL, 0},
     }, {
         .name = "muls.ad.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_LH, 0},
     }, {
         .name = "muls.ad.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_LL, 0},
     }, {
         .name = "muls.da.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_HH, 0},
     }, {
         .name = "muls.da.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_HL, 0},
     }, {
         .name = "muls.da.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_LH, 0},
     }, {
         .name = "muls.da.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_LL, 0},
     }, {
         .name = "muls.dd.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_HH, 0},
     }, {
         .name = "muls.dd.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_HL, 0},
     }, {
         .name = "muls.dd.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_LH, 0},
     }, {
         .name = "muls.dd.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_MULS, MAC16_LL, 0},
     }, {
         .name = "mulsh",
+        .prototype = "oii",
         .translate = translate_mulh,
         .par = (const uint32_t[]){true},
     }, {
         .name = "muluh",
+        .prototype = "oii",
         .translate = translate_mulh,
         .par = (const uint32_t[]){false},
     }, {
         .name = "neg",
+        .prototype = "oi",
         .translate = translate_neg,
     }, {
         .name = (const char * const[]) {
@@ -3587,23 +3749,29 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_NAME_ARRAY,
     }, {
         .name = "nsa",
+        .prototype = "oi",
         .translate = translate_nsa,
     }, {
         .name = "nsau",
+        .prototype = "oi",
         .translate = translate_nsau,
     }, {
         .name = "or",
+        .prototype = "oii",
         .translate = translate_or,
     }, {
         .name = "orb",
+        .prototype = "oii",
         .translate = translate_boolean,
         .par = (const uint32_t[]){BOOLEAN_OR},
     }, {
         .name = "orbc",
+        .prototype = "oii",
         .translate = translate_boolean,
         .par = (const uint32_t[]){BOOLEAN_ORC},
     }, {
         .name = "pdtlb",
+        .prototype = "oi",
         .translate = translate_ptlb,
         .par = (const uint32_t[]){true},
         .op_flags = XTENSA_OP_PRIVILEGED,
@@ -3624,42 +3792,51 @@ static const XtensaOpcodeOps core_ops[] = {
         .translate = translate_nop,
     }, {
         .name = "pitlb",
+        .prototype = "oi",
         .translate = translate_ptlb,
         .par = (const uint32_t[]){false},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "pptlb",
+        .prototype = "oi",
         .translate = translate_pptlb,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "quos",
+        .prototype = "oii",
         .translate = translate_quos,
         .par = (const uint32_t[]){true},
         .op_flags = XTENSA_OP_DIVIDE_BY_ZERO,
     }, {
         .name = "quou",
+        .prototype = "oii",
         .translate = translate_quou,
         .op_flags = XTENSA_OP_DIVIDE_BY_ZERO,
     }, {
         .name = "rdtlb0",
+        .prototype = "oi",
         .translate = translate_rtlb,
         .par = (const uint32_t[]){true, 0},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rdtlb1",
+        .prototype = "oi",
         .translate = translate_rtlb,
         .par = (const uint32_t[]){true, 1},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "read_impwire",
+        .prototype = "o",
         .translate = translate_read_impwire,
     }, {
         .name = "rems",
+        .prototype = "oii",
         .translate = translate_quos,
         .par = (const uint32_t[]){false},
         .op_flags = XTENSA_OP_DIVIDE_BY_ZERO,
     }, {
         .name = "remu",
+        .prototype = "oii",
         .translate = translate_remu,
         .op_flags = XTENSA_OP_DIVIDE_BY_ZERO,
     }, {
@@ -3710,20 +3887,24 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_CHECK_INTERRUPTS,
     }, {
         .name = "ritlb0",
+        .prototype = "oi",
         .translate = translate_rtlb,
         .par = (const uint32_t[]){false, 0},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "ritlb1",
+        .prototype = "oi",
         .translate = translate_rtlb,
         .par = (const uint32_t[]){false, 1},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rptlb0",
+        .prototype = "oi",
         .translate = translate_rptlb0,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rptlb1",
+        .prototype = "oi",
         .translate = translate_rptlb1,
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
@@ -3734,6 +3915,7 @@ static const XtensaOpcodeOps core_ops[] = {
             XTENSA_OP_SYNC_REGISTER_WINDOW,
     }, {
         .name = "rsil",
+        .prototype = "o",
         .translate = translate_rsil,
         .op_flags =
             XTENSA_OP_PRIVILEGED |
@@ -3741,16 +3923,19 @@ static const XtensaOpcodeOps core_ops[] = {
             XTENSA_OP_CHECK_INTERRUPTS,
     }, {
         .name = "rsr.176",
+        .prototype = "o",
         .translate = translate_rsr,
         .par = (const uint32_t[]){176},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.208",
+        .prototype = "o",
         .translate = translate_rsr,
         .par = (const uint32_t[]){208},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.acchi",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3759,6 +3944,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.acclo",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3767,6 +3953,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.atomctl",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3776,6 +3963,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.br",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3784,6 +3972,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.cacheadrdis",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3793,6 +3982,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.cacheattr",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3802,6 +3992,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.ccompare0",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_ccompare,
         .par = (const uint32_t[]){
@@ -3811,6 +4002,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.ccompare1",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_ccompare,
         .par = (const uint32_t[]){
@@ -3820,6 +4012,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.ccompare2",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_ccompare,
         .par = (const uint32_t[]){
@@ -3829,6 +4022,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.ccount",
+        .prototype = "o",
         .translate = translate_rsr_ccount,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3838,16 +4032,19 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "rsr.configid0",
+        .prototype = "o",
         .translate = translate_rsr,
         .par = (const uint32_t[]){CONFIGID0},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.configid1",
+        .prototype = "o",
         .translate = translate_rsr,
         .par = (const uint32_t[]){CONFIGID1},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.cpenable",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3857,6 +4054,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.dbreaka0",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -3866,6 +4064,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.dbreaka1",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -3875,6 +4074,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.dbreakc0",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -3884,6 +4084,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.dbreakc1",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -3893,6 +4094,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.ddr",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3902,6 +4104,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.debugcause",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3911,6 +4114,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.depc",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3920,6 +4124,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.dtlbcfg",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3929,6 +4134,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.epc1",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -3938,6 +4144,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.epc2",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -3947,6 +4154,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.epc3",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -3956,6 +4164,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.epc4",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -3965,6 +4174,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.epc5",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -3974,6 +4184,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.epc6",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -3983,6 +4194,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.epc7",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -3992,6 +4204,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.eps2",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4001,6 +4214,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.eps3",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4010,6 +4224,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.eps4",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4019,6 +4234,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.eps5",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4028,6 +4244,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.eps6",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4037,6 +4254,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.eps7",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4046,11 +4264,13 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.eraccess",
+        .prototype = "o",
         .translate = translate_rsr,
         .par = (const uint32_t[]){ERACCESS},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.exccause",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4060,6 +4280,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.excsave1",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4069,6 +4290,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.excsave2",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4078,6 +4300,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.excsave3",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4087,6 +4310,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.excsave4",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4096,6 +4320,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.excsave5",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4105,6 +4330,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.excsave6",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4114,6 +4340,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.excsave7",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4123,6 +4350,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.excvaddr",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4132,6 +4360,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.ibreaka0",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_ibreak,
         .par = (const uint32_t[]){
@@ -4141,6 +4370,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.ibreaka1",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_ibreak,
         .par = (const uint32_t[]){
@@ -4150,6 +4380,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.ibreakenable",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4159,6 +4390,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.icount",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4168,6 +4400,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.icountlevel",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4177,6 +4410,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.intclear",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4186,6 +4420,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.intenable",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4195,6 +4430,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.interrupt",
+        .prototype = "o",
         .translate = translate_rsr_ccount,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4204,6 +4440,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "rsr.intset",
+        .prototype = "o",
         .translate = translate_rsr_ccount,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4213,6 +4450,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "rsr.itlbcfg",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4222,6 +4460,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.lbeg",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4230,6 +4469,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.lcount",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4238,6 +4478,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.lend",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4246,6 +4487,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.litbase",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4254,6 +4496,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.m0",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4262,6 +4505,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.m1",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4270,6 +4514,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.m2",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4278,6 +4523,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.m3",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4286,11 +4532,13 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.memctl",
+        .prototype = "o",
         .translate = translate_rsr,
         .par = (const uint32_t[]){MEMCTL},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.mecr",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4300,6 +4548,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.mepc",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4309,6 +4558,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.meps",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4318,6 +4568,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.mesave",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4327,6 +4578,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.mesr",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4336,6 +4588,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.mevaddr",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4345,6 +4598,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.misc0",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4354,6 +4608,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.misc1",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4363,6 +4618,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.misc2",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4372,6 +4628,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.misc3",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4381,6 +4638,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.mpucfg",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4390,6 +4648,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.mpuenb",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4399,10 +4658,12 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.prefctl",
+        .prototype = "o",
         .translate = translate_rsr,
         .par = (const uint32_t[]){PREFCTL},
     }, {
         .name = "rsr.prid",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4412,6 +4673,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.ps",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4421,6 +4683,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.ptevaddr",
+        .prototype = "o",
         .translate = translate_rsr_ptevaddr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4430,6 +4693,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.rasid",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4439,10 +4703,12 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.sar",
+        .prototype = "o",
         .translate = translate_rsr,
         .par = (const uint32_t[]){SAR},
     }, {
         .name = "rsr.scompare1",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4451,6 +4717,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "rsr.vecbase",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4460,6 +4727,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.windowbase",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4469,6 +4737,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "rsr.windowstart",
+        .prototype = "o",
         .translate = translate_rsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4481,52 +4750,63 @@ static const XtensaOpcodeOps core_ops[] = {
         .translate = translate_nop,
     }, {
         .name = "rur.expstate",
+        .prototype = "o",
         .translate = translate_rur,
         .par = (const uint32_t[]){EXPSTATE},
     }, {
         .name = "rur.threadptr",
+        .prototype = "o",
         .translate = translate_rur,
         .par = (const uint32_t[]){THREADPTR},
     }, {
         .name = "s16i",
+        .prototype = "ii",
         .translate = translate_ldst,
         .par = (const uint32_t[]){MO_TEUW, false, true},
         .op_flags = XTENSA_OP_STORE,
     }, {
         .name = "s32c1i",
+        .prototype = "mi",
         .translate = translate_s32c1i,
         .op_flags = XTENSA_OP_LOAD | XTENSA_OP_STORE,
     }, {
         .name = "s32e",
+        .prototype = "ii",
         .translate = translate_s32e,
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_STORE,
     }, {
         .name = "s32ex",
+        .prototype = "mi",
         .translate = translate_s32ex,
         .op_flags = XTENSA_OP_LOAD | XTENSA_OP_STORE,
     }, {
         .name = (const char * const[]) {
             "s32i", "s32i.n", "s32nb", NULL,
         },
+        .prototype = "ii",
         .translate = translate_ldst,
         .par = (const uint32_t[]){MO_TEUL, false, true},
         .op_flags = XTENSA_OP_NAME_ARRAY | XTENSA_OP_STORE,
     }, {
         .name = "s32ri",
+        .prototype = "ii",
         .translate = translate_ldst,
         .par = (const uint32_t[]){MO_TEUL | MO_ALIGN, true, true},
         .op_flags = XTENSA_OP_STORE,
     }, {
         .name = "s8i",
+        .prototype = "ii",
         .translate = translate_ldst,
         .par = (const uint32_t[]){MO_UB, false, true},
         .op_flags = XTENSA_OP_STORE,
     }, {
         .name = "salt",
+        .prototype = "oii",
         .translate = translate_salt,
         .par = (const uint32_t[]){TCG_COND_LT},
     }, {
         .name = "saltu",
+        .prototype = "oii",
         .translate = translate_salt,
         .par = (const uint32_t[]){TCG_COND_LTU},
     }, {
@@ -4542,6 +4822,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .translate = translate_setb_expstate,
     }, {
         .name = "sext",
+        .prototype = "oi",
         .translate = translate_sext,
     }, {
         .name = "sict",
@@ -4558,53 +4839,68 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "sll",
+        .prototype = "oi",
         .translate = translate_sll,
     }, {
         .name = "slli",
+        .prototype = "oi",
         .translate = translate_slli,
     }, {
         .name = "sra",
+        .prototype = "oi",
         .translate = translate_sra,
     }, {
         .name = "srai",
+        .prototype = "oi",
         .translate = translate_srai,
     }, {
         .name = "src",
+        .prototype = "oii",
         .translate = translate_src,
     }, {
         .name = "srl",
+        .prototype = "oi",
         .translate = translate_srl,
     }, {
         .name = "srli",
+        .prototype = "oi",
         .translate = translate_srli,
     }, {
         .name = "ssa8b",
+        .prototype = "i",
         .translate = translate_ssa8b,
     }, {
         .name = "ssa8l",
+        .prototype = "i",
         .translate = translate_ssa8l,
     }, {
         .name = "ssai",
         .translate = translate_ssai,
     }, {
         .name = "ssl",
+        .prototype = "i",
         .translate = translate_ssl,
     }, {
         .name = "ssr",
+        .prototype = "i",
         .translate = translate_ssr,
     }, {
         .name = "sub",
+        .prototype = "oii",
         .translate = translate_sub,
     }, {
         .name = "subx2",
+        .prototype = "oii",
         .translate = translate_subx,
         .par = (const uint32_t[]){1},
     }, {
         .name = "subx4",
+        .prototype = "oii",
         .translate = translate_subx,
         .par = (const uint32_t[]){2},
     }, {
         .name = "subx8",
+        .prototype = "oii",
         .translate = translate_subx,
         .par = (const uint32_t[]){3},
     }, {
@@ -4612,18 +4908,22 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_SYSCALL,
     }, {
         .name = "umul.aa.hh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_UMUL, MAC16_HH, 0},
     }, {
         .name = "umul.aa.hl",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_UMUL, MAC16_HL, 0},
     }, {
         .name = "umul.aa.lh",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_UMUL, MAC16_LH, 0},
     }, {
         .name = "umul.aa.ll",
+        .prototype = "ii",
         .translate = translate_mac16,
         .par = (const uint32_t[]){MAC16_UMUL, MAC16_LL, 0},
     }, {
@@ -4632,6 +4932,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "wdtlb",
+        .prototype = "ii",
         .translate = translate_wtlb,
         .par = (const uint32_t[]){true},
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
@@ -4642,15 +4943,18 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "witlb",
+        .prototype = "ii",
         .translate = translate_wtlb,
         .par = (const uint32_t[]){false},
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wptlb",
+        .prototype = "ii",
         .translate = translate_wptlb,
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wrmsk_expstate",
+        .prototype = "ii",
         .translate = translate_wrmsk_expstate,
     }, {
         .name = "wsr.176",
@@ -4660,6 +4964,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "wsr.acchi",
+        .prototype = "i",
         .translate = translate_wsr_acchi,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4668,6 +4973,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "wsr.acclo",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4676,6 +4982,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "wsr.atomctl",
+        .prototype = "i",
         .translate = translate_wsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4686,6 +4993,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.br",
+        .prototype = "i",
         .translate = translate_wsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4695,6 +5003,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "wsr.cacheadrdis",
+        .prototype = "i",
         .translate = translate_wsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4705,6 +5014,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.cacheattr",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4714,6 +5024,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.ccompare0",
+        .prototype = "i",
         .translate = translate_wsr_ccompare,
         .test_exceptions = test_exceptions_ccompare,
         .par = (const uint32_t[]){
@@ -4723,6 +5034,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "wsr.ccompare1",
+        .prototype = "i",
         .translate = translate_wsr_ccompare,
         .test_exceptions = test_exceptions_ccompare,
         .par = (const uint32_t[]){
@@ -4732,6 +5044,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "wsr.ccompare2",
+        .prototype = "i",
         .translate = translate_wsr_ccompare,
         .test_exceptions = test_exceptions_ccompare,
         .par = (const uint32_t[]){
@@ -4741,6 +5054,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "wsr.ccount",
+        .prototype = "i",
         .translate = translate_wsr_ccount,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4756,6 +5070,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "wsr.cpenable",
+        .prototype = "i",
         .translate = translate_wsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4766,6 +5081,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wsr.dbreaka0",
+        .prototype = "i",
         .translate = translate_wsr_dbreaka,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -4775,6 +5091,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.dbreaka1",
+        .prototype = "i",
         .translate = translate_wsr_dbreaka,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -4784,6 +5101,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.dbreakc0",
+        .prototype = "i",
         .translate = translate_wsr_dbreakc,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -4793,6 +5111,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.dbreakc1",
+        .prototype = "i",
         .translate = translate_wsr_dbreakc,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -4802,6 +5121,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.ddr",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4814,6 +5134,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "wsr.depc",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4823,6 +5144,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.dtlbcfg",
+        .prototype = "i",
         .translate = translate_wsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4833,6 +5155,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.epc1",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4842,6 +5165,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.epc2",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4851,6 +5175,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.epc3",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4860,6 +5185,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.epc4",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4869,6 +5195,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.epc5",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4878,6 +5205,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.epc6",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4887,6 +5215,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.epc7",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4896,6 +5225,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.eps2",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4905,6 +5235,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.eps3",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4914,6 +5245,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.eps4",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4923,6 +5255,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.eps5",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4932,6 +5265,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.eps6",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4941,6 +5275,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.eps7",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4950,6 +5285,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.eraccess",
+        .prototype = "i",
         .translate = translate_wsr_mask,
         .par = (const uint32_t[]){
             ERACCESS,
@@ -4959,6 +5295,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.exccause",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4968,6 +5305,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.excsave1",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -4977,6 +5315,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.excsave2",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4986,6 +5325,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.excsave3",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -4995,6 +5335,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.excsave4",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5004,6 +5345,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.excsave5",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5013,6 +5355,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.excsave6",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5022,6 +5365,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.excsave7",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5031,6 +5375,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.excvaddr",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5040,6 +5385,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.ibreaka0",
+        .prototype = "i",
         .translate = translate_wsr_ibreaka,
         .test_exceptions = test_exceptions_ibreak,
         .par = (const uint32_t[]){
@@ -5049,6 +5395,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "wsr.ibreaka1",
+        .prototype = "i",
         .translate = translate_wsr_ibreaka,
         .test_exceptions = test_exceptions_ibreak,
         .par = (const uint32_t[]){
@@ -5058,6 +5405,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "wsr.ibreakenable",
+        .prototype = "i",
         .translate = translate_wsr_ibreakenable,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5067,6 +5415,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "wsr.icount",
+        .prototype = "i",
         .translate = translate_wsr_icount,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5076,6 +5425,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.icountlevel",
+        .prototype = "i",
         .translate = translate_wsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5086,6 +5436,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wsr.intclear",
+        .prototype = "i",
         .translate = translate_wsr_intclear,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5098,6 +5449,7 @@ static const XtensaOpcodeOps core_ops[] = {
             XTENSA_OP_CHECK_INTERRUPTS,
     }, {
         .name = "wsr.intenable",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5110,6 +5462,7 @@ static const XtensaOpcodeOps core_ops[] = {
             XTENSA_OP_CHECK_INTERRUPTS,
     }, {
         .name = "wsr.interrupt",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5122,6 +5475,7 @@ static const XtensaOpcodeOps core_ops[] = {
             XTENSA_OP_CHECK_INTERRUPTS,
     }, {
         .name = "wsr.intset",
+        .prototype = "i",
         .translate = translate_wsr_intset,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5134,6 +5488,7 @@ static const XtensaOpcodeOps core_ops[] = {
             XTENSA_OP_CHECK_INTERRUPTS,
     }, {
         .name = "wsr.itlbcfg",
+        .prototype = "i",
         .translate = translate_wsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5144,6 +5499,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.lbeg",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5153,6 +5509,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wsr.lcount",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5161,6 +5518,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "wsr.lend",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5170,6 +5528,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wsr.litbase",
+        .prototype = "i",
         .translate = translate_wsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5180,6 +5539,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wsr.m0",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5188,6 +5548,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "wsr.m1",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5196,6 +5557,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "wsr.m2",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5204,6 +5566,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "wsr.m3",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5212,11 +5575,13 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "wsr.memctl",
+        .prototype = "i",
         .translate = translate_wsr_memctl,
         .par = (const uint32_t[]){MEMCTL},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.mecr",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5226,6 +5591,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.mepc",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5235,6 +5601,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.meps",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5244,6 +5611,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.mesave",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5253,6 +5621,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.mesr",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5262,6 +5631,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.mevaddr",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5271,6 +5641,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.misc0",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5280,6 +5651,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.misc1",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5289,6 +5661,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.misc2",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5298,6 +5671,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.misc3",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5307,6 +5681,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.mmid",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5316,6 +5691,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.mpuenb",
+        .prototype = "i",
         .translate = translate_wsr_mpuenb,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5325,6 +5701,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wsr.prefctl",
+        .prototype = "i",
         .translate = translate_wsr,
         .par = (const uint32_t[]){PREFCTL},
     }, {
@@ -5332,6 +5709,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "wsr.ps",
+        .prototype = "i",
         .translate = translate_wsr_ps,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5344,6 +5722,7 @@ static const XtensaOpcodeOps core_ops[] = {
             XTENSA_OP_CHECK_INTERRUPTS,
     }, {
         .name = "wsr.ptevaddr",
+        .prototype = "i",
         .translate = translate_wsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5354,6 +5733,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.rasid",
+        .prototype = "i",
         .translate = translate_wsr_rasid,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5363,10 +5743,12 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wsr.sar",
+        .prototype = "i",
         .translate = translate_wsr_sar,
         .par = (const uint32_t[]){SAR},
     }, {
         .name = "wsr.scompare1",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5375,6 +5757,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "wsr.vecbase",
+        .prototype = "i",
         .translate = translate_wsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5384,6 +5767,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "wsr.windowbase",
+        .prototype = "i",
         .translate = translate_wsr_windowbase,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5395,6 +5779,7 @@ static const XtensaOpcodeOps core_ops[] = {
             XTENSA_OP_SYNC_REGISTER_WINDOW,
     }, {
         .name = "wsr.windowstart",
+        .prototype = "i",
         .translate = translate_wsr_windowstart,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5404,17 +5789,21 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "wur.expstate",
+        .prototype = "i",
         .translate = translate_wur,
         .par = (const uint32_t[]){EXPSTATE},
     }, {
         .name = "wur.threadptr",
+        .prototype = "i",
         .translate = translate_wur,
         .par = (const uint32_t[]){THREADPTR},
     }, {
         .name = "xor",
+        .prototype = "oii",
         .translate = translate_xor,
     }, {
         .name = "xorb",
+        .prototype = "oii",
         .translate = translate_boolean,
         .par = (const uint32_t[]){BOOLEAN_XOR},
     }, {
@@ -5425,6 +5814,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "xsr.acchi",
+        .prototype = "m",
         .translate = translate_xsr_acchi,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5433,6 +5823,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "xsr.acclo",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5441,6 +5832,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "xsr.atomctl",
+        .prototype = "m",
         .translate = translate_xsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5451,6 +5843,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.br",
+        .prototype = "m",
         .translate = translate_xsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5460,6 +5853,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "xsr.cacheadrdis",
+        .prototype = "m",
         .translate = translate_xsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5470,6 +5864,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.cacheattr",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5479,6 +5874,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.ccompare0",
+        .prototype = "m",
         .translate = translate_xsr_ccompare,
         .test_exceptions = test_exceptions_ccompare,
         .par = (const uint32_t[]){
@@ -5488,6 +5884,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "xsr.ccompare1",
+        .prototype = "m",
         .translate = translate_xsr_ccompare,
         .test_exceptions = test_exceptions_ccompare,
         .par = (const uint32_t[]){
@@ -5497,6 +5894,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "xsr.ccompare2",
+        .prototype = "m",
         .translate = translate_xsr_ccompare,
         .test_exceptions = test_exceptions_ccompare,
         .par = (const uint32_t[]){
@@ -5506,6 +5904,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "xsr.ccount",
+        .prototype = "m",
         .translate = translate_xsr_ccount,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5521,6 +5920,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "xsr.cpenable",
+        .prototype = "m",
         .translate = translate_xsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5531,6 +5931,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "xsr.dbreaka0",
+        .prototype = "m",
         .translate = translate_xsr_dbreaka,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -5540,6 +5941,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.dbreaka1",
+        .prototype = "m",
         .translate = translate_xsr_dbreaka,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -5549,6 +5951,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.dbreakc0",
+        .prototype = "m",
         .translate = translate_xsr_dbreakc,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -5558,6 +5961,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.dbreakc1",
+        .prototype = "m",
         .translate = translate_xsr_dbreakc,
         .test_exceptions = test_exceptions_dbreak,
         .par = (const uint32_t[]){
@@ -5567,6 +5971,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.ddr",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5579,6 +5984,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "xsr.depc",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5588,6 +5994,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.dtlbcfg",
+        .prototype = "m",
         .translate = translate_xsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5598,6 +6005,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.epc1",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5607,6 +6015,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.epc2",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5616,6 +6025,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.epc3",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5625,6 +6035,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.epc4",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5634,6 +6045,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.epc5",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5643,6 +6055,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.epc6",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5652,6 +6065,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.epc7",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5661,6 +6075,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.eps2",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5670,6 +6085,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.eps3",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5679,6 +6095,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.eps4",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5688,6 +6105,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.eps5",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5697,6 +6115,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.eps6",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5706,6 +6125,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.eps7",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5715,6 +6135,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.eraccess",
+        .prototype = "m",
         .translate = translate_xsr_mask,
         .par = (const uint32_t[]){
             ERACCESS,
@@ -5724,6 +6145,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.exccause",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5733,6 +6155,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.excsave1",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5742,6 +6165,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.excsave2",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5751,6 +6175,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.excsave3",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5760,6 +6185,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.excsave4",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5769,6 +6195,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.excsave5",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5778,6 +6205,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.excsave6",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5787,6 +6215,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.excsave7",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_hpi,
         .par = (const uint32_t[]){
@@ -5796,6 +6225,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.excvaddr",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5805,6 +6235,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.ibreaka0",
+        .prototype = "m",
         .translate = translate_xsr_ibreaka,
         .test_exceptions = test_exceptions_ibreak,
         .par = (const uint32_t[]){
@@ -5814,6 +6245,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "xsr.ibreaka1",
+        .prototype = "m",
         .translate = translate_xsr_ibreaka,
         .test_exceptions = test_exceptions_ibreak,
         .par = (const uint32_t[]){
@@ -5823,6 +6255,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "xsr.ibreakenable",
+        .prototype = "m",
         .translate = translate_xsr_ibreakenable,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5832,6 +6265,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_0,
     }, {
         .name = "xsr.icount",
+        .prototype = "m",
         .translate = translate_xsr_icount,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5841,6 +6275,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.icountlevel",
+        .prototype = "m",
         .translate = translate_xsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5854,6 +6289,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "xsr.intenable",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5872,6 +6308,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "xsr.itlbcfg",
+        .prototype = "m",
         .translate = translate_xsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5882,6 +6319,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.lbeg",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5891,6 +6329,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "xsr.lcount",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5899,6 +6338,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "xsr.lend",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5908,6 +6348,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "xsr.litbase",
+        .prototype = "m",
         .translate = translate_xsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5918,6 +6359,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "xsr.m0",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5926,6 +6368,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "xsr.m1",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5934,6 +6377,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "xsr.m2",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5942,6 +6386,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "xsr.m3",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5950,11 +6395,13 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "xsr.memctl",
+        .prototype = "m",
         .translate = translate_xsr_memctl,
         .par = (const uint32_t[]){MEMCTL},
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.mecr",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5964,6 +6411,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.mepc",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5973,6 +6421,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.meps",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5982,6 +6431,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.mesave",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -5991,6 +6441,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.mesr",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6000,6 +6451,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.mevaddr",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6009,6 +6461,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.misc0",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6018,6 +6471,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.misc1",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6027,6 +6481,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.misc2",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6036,6 +6491,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.misc3",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6045,6 +6501,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.mpuenb",
+        .prototype = "m",
         .translate = translate_xsr_mpuenb,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6054,6 +6511,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "xsr.prefctl",
+        .prototype = "m",
         .translate = translate_xsr,
         .par = (const uint32_t[]){PREFCTL},
     }, {
@@ -6061,6 +6519,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_ILL,
     }, {
         .name = "xsr.ps",
+        .prototype = "m",
         .translate = translate_xsr_ps,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6073,6 +6532,7 @@ static const XtensaOpcodeOps core_ops[] = {
             XTENSA_OP_CHECK_INTERRUPTS,
     }, {
         .name = "xsr.ptevaddr",
+        .prototype = "m",
         .translate = translate_xsr_mask,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6083,6 +6543,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.rasid",
+        .prototype = "m",
         .translate = translate_xsr_rasid,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6092,10 +6553,12 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED | XTENSA_OP_EXIT_TB_M1,
     }, {
         .name = "xsr.sar",
+        .prototype = "m",
         .translate = translate_xsr_sar,
         .par = (const uint32_t[]){SAR},
     }, {
         .name = "xsr.scompare1",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6104,6 +6567,7 @@ static const XtensaOpcodeOps core_ops[] = {
         },
     }, {
         .name = "xsr.vecbase",
+        .prototype = "m",
         .translate = translate_xsr,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6113,6 +6577,7 @@ static const XtensaOpcodeOps core_ops[] = {
         .op_flags = XTENSA_OP_PRIVILEGED,
     }, {
         .name = "xsr.windowbase",
+        .prototype = "m",
         .translate = translate_xsr_windowbase,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6124,6 +6589,7 @@ static const XtensaOpcodeOps core_ops[] = {
             XTENSA_OP_SYNC_REGISTER_WINDOW,
     }, {
         .name = "xsr.windowstart",
+        .prototype = "m",
         .translate = translate_xsr_windowstart,
         .test_exceptions = test_exceptions_sr,
         .par = (const uint32_t[]){
@@ -6637,209 +7103,251 @@ static void translate_wur_fpu2k_fsr(DisasContext *dc, const OpcodeArg arg[],
 static const XtensaOpcodeOps fpu2000_ops[] = {
     {
         .name = "abs.s",
+        .prototype = "oi",
         .translate = translate_abs_s,
         .coprocessor = 0x1,
     }, {
         .name = "add.s",
+        .prototype = "oii",
         .translate = translate_fpu2k_add_s,
         .coprocessor = 0x1,
     }, {
         .name = "ceil.s",
+        .prototype = "oi",
         .translate = translate_ftoi_s,
         .par = (const uint32_t[]){float_round_up, false},
         .coprocessor = 0x1,
     }, {
         .name = "float.s",
+        .prototype = "oi",
         .translate = translate_float_s,
         .par = (const uint32_t[]){false},
         .coprocessor = 0x1,
     }, {
         .name = "floor.s",
+        .prototype = "oi",
         .translate = translate_ftoi_s,
         .par = (const uint32_t[]){float_round_down, false},
         .coprocessor = 0x1,
     }, {
         .name = "lsi",
+        .prototype = "oi",
         .translate = translate_ldsti,
         .par = (const uint32_t[]){false, false},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "lsiu",
+        .prototype = "om",
         .translate = translate_ldsti,
         .par = (const uint32_t[]){false, true},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "lsx",
+        .prototype = "oii",
         .translate = translate_ldstx,
         .par = (const uint32_t[]){false, false},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "lsxu",
+        .prototype = "omi",
         .translate = translate_ldstx,
         .par = (const uint32_t[]){false, true},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "madd.s",
+        .prototype = "mii",
         .translate = translate_fpu2k_madd_s,
         .coprocessor = 0x1,
     }, {
         .name = "mov.s",
+        .prototype = "oi",
         .translate = translate_mov_s,
         .coprocessor = 0x1,
     }, {
         .name = "moveqz.s",
+        .prototype = "mii",
         .translate = translate_movcond_s,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .coprocessor = 0x1,
     }, {
         .name = "movf.s",
+        .prototype = "mii",
         .translate = translate_movp_s,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .coprocessor = 0x1,
     }, {
         .name = "movgez.s",
+        .prototype = "mii",
         .translate = translate_movcond_s,
         .par = (const uint32_t[]){TCG_COND_GE},
         .coprocessor = 0x1,
     }, {
         .name = "movltz.s",
+        .prototype = "mii",
         .translate = translate_movcond_s,
         .par = (const uint32_t[]){TCG_COND_LT},
         .coprocessor = 0x1,
     }, {
         .name = "movnez.s",
+        .prototype = "mii",
         .translate = translate_movcond_s,
         .par = (const uint32_t[]){TCG_COND_NE},
         .coprocessor = 0x1,
     }, {
         .name = "movt.s",
+        .prototype = "mii",
         .translate = translate_movp_s,
         .par = (const uint32_t[]){TCG_COND_NE},
         .coprocessor = 0x1,
     }, {
         .name = "msub.s",
+        .prototype = "mii",
         .translate = translate_fpu2k_msub_s,
         .coprocessor = 0x1,
     }, {
         .name = "mul.s",
+        .prototype = "oii",
         .translate = translate_fpu2k_mul_s,
         .coprocessor = 0x1,
     }, {
         .name = "neg.s",
+        .prototype = "oi",
         .translate = translate_neg_s,
         .coprocessor = 0x1,
     }, {
         .name = "oeq.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_OEQ},
         .coprocessor = 0x1,
     }, {
         .name = "ole.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_OLE},
         .coprocessor = 0x1,
     }, {
         .name = "olt.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_OLT},
         .coprocessor = 0x1,
     }, {
         .name = "rfr",
+        .prototype = "oi",
         .translate = translate_rfr_s,
         .coprocessor = 0x1,
     }, {
         .name = "round.s",
+        .prototype = "oi",
         .translate = translate_ftoi_s,
         .par = (const uint32_t[]){float_round_nearest_even, false},
         .coprocessor = 0x1,
     }, {
         .name = "rur.fcr",
+        .prototype = "o",
         .translate = translate_rur,
         .par = (const uint32_t[]){FCR},
         .coprocessor = 0x1,
     }, {
         .name = "rur.fsr",
+        .prototype = "o",
         .translate = translate_rur,
         .par = (const uint32_t[]){FSR},
         .coprocessor = 0x1,
     }, {
         .name = "ssi",
+        .prototype = "ii",
         .translate = translate_ldsti,
         .par = (const uint32_t[]){true, false},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "ssiu",
+        .prototype = "im",
         .translate = translate_ldsti,
         .par = (const uint32_t[]){true, true},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "ssx",
+        .prototype = "iii",
         .translate = translate_ldstx,
         .par = (const uint32_t[]){true, false},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "ssxu",
+        .prototype = "imi",
         .translate = translate_ldstx,
         .par = (const uint32_t[]){true, true},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "sub.s",
+        .prototype = "oii",
         .translate = translate_fpu2k_sub_s,
         .coprocessor = 0x1,
     }, {
         .name = "trunc.s",
+        .prototype = "oi",
         .translate = translate_ftoi_s,
         .par = (const uint32_t[]){float_round_to_zero, false},
         .coprocessor = 0x1,
     }, {
         .name = "ueq.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_UEQ},
         .coprocessor = 0x1,
     }, {
         .name = "ufloat.s",
+        .prototype = "oi",
         .translate = translate_float_s,
         .par = (const uint32_t[]){true},
         .coprocessor = 0x1,
     }, {
         .name = "ule.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_ULE},
         .coprocessor = 0x1,
     }, {
         .name = "ult.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_ULT},
         .coprocessor = 0x1,
     }, {
         .name = "un.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_UN},
         .coprocessor = 0x1,
     }, {
         .name = "utrunc.s",
+        .prototype = "oi",
         .translate = translate_ftoi_s,
         .par = (const uint32_t[]){float_round_to_zero, true},
         .coprocessor = 0x1,
     }, {
         .name = "wfr",
+        .prototype = "oi",
         .translate = translate_wfr_s,
         .coprocessor = 0x1,
     }, {
         .name = "wur.fcr",
+        .prototype = "i",
         .translate = translate_wur_fpu2k_fcr,
         .par = (const uint32_t[]){FCR},
         .coprocessor = 0x1,
     }, {
         .name = "wur.fsr",
+        .prototype = "i",
         .translate = translate_wur_fpu2k_fsr,
         .par = (const uint32_t[]){FSR},
         .coprocessor = 0x1,
@@ -7149,18 +7657,22 @@ static void translate_wur_fpu_fsr(DisasContext *dc, const OpcodeArg arg[],
 static const XtensaOpcodeOps fpu_ops[] = {
     {
         .name = "abs.d",
+        .prototype = "oi",
         .translate = translate_abs_d,
         .coprocessor = 0x1,
     }, {
         .name = "abs.s",
+        .prototype = "oi",
         .translate = translate_abs_s,
         .coprocessor = 0x1,
     }, {
         .name = "add.d",
+        .prototype = "oii",
         .translate = translate_add_d,
         .coprocessor = 0x1,
     }, {
         .name = "add.s",
+        .prototype = "oii",
         .translate = translate_add_s,
         .coprocessor = 0x1,
     }, {
@@ -7173,36 +7685,44 @@ static const XtensaOpcodeOps fpu_ops[] = {
         .coprocessor = 0x1,
     }, {
         .name = "addexpm.d",
+        .prototype = "oi",
         .translate = translate_mov_s,
         .coprocessor = 0x1,
     }, {
         .name = "addexpm.s",
+        .prototype = "oi",
         .translate = translate_mov_s,
         .coprocessor = 0x1,
     }, {
         .name = "ceil.d",
+        .prototype = "oi",
         .translate = translate_ftoi_d,
         .par = (const uint32_t[]){float_round_up, false},
         .coprocessor = 0x1,
     }, {
         .name = "ceil.s",
+        .prototype = "oi",
         .translate = translate_ftoi_s,
         .par = (const uint32_t[]){float_round_up, false},
         .coprocessor = 0x1,
     }, {
         .name = "const.d",
+        .prototype = "o",
         .translate = translate_const_d,
         .coprocessor = 0x1,
     }, {
         .name = "const.s",
+        .prototype = "o",
         .translate = translate_const_s,
         .coprocessor = 0x1,
     }, {
         .name = "cvtd.s",
+        .prototype = "oi",
         .translate = translate_cvtd_s,
         .coprocessor = 0x1,
     }, {
         .name = "cvts.d",
+        .prototype = "oi",
         .translate = translate_cvts_d,
         .coprocessor = 0x1,
     }, {
@@ -7223,102 +7743,120 @@ static const XtensaOpcodeOps fpu_ops[] = {
         .coprocessor = 0x1,
     }, {
         .name = "float.d",
+        .prototype = "oi",
         .translate = translate_float_d,
         .par = (const uint32_t[]){false},
         .coprocessor = 0x1,
     }, {
         .name = "float.s",
+        .prototype = "oi",
         .translate = translate_float_s,
         .par = (const uint32_t[]){false},
         .coprocessor = 0x1,
     }, {
         .name = "floor.d",
+        .prototype = "oi",
         .translate = translate_ftoi_d,
         .par = (const uint32_t[]){float_round_down, false},
         .coprocessor = 0x1,
     }, {
         .name = "floor.s",
+        .prototype = "oi",
         .translate = translate_ftoi_s,
         .par = (const uint32_t[]){float_round_down, false},
         .coprocessor = 0x1,
     }, {
         .name = "ldi",
+        .prototype = "oi",
         .translate = translate_ldsti_d,
         .par = (const uint32_t[]){false, true, false},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "ldip",
+        .prototype = "om",
         .translate = translate_ldsti_d,
         .par = (const uint32_t[]){false, false, true},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "ldiu",
+        .prototype = "om",
         .translate = translate_ldsti_d,
         .par = (const uint32_t[]){false, true, true},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "ldx",
+        .prototype = "oii",
         .translate = translate_ldstx_d,
         .par = (const uint32_t[]){false, true, false},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "ldxp",
+        .prototype = "omi",
         .translate = translate_ldstx_d,
         .par = (const uint32_t[]){false, false, true},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "ldxu",
+        .prototype = "omi",
         .translate = translate_ldstx_d,
         .par = (const uint32_t[]){false, true, true},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "lsi",
+        .prototype = "oi",
         .translate = translate_ldsti_s,
         .par = (const uint32_t[]){false, true, false},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "lsip",
+        .prototype = "om",
         .translate = translate_ldsti_s,
         .par = (const uint32_t[]){false, false, true},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "lsiu",
+        .prototype = "om",
         .translate = translate_ldsti_s,
         .par = (const uint32_t[]){false, true, true},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "lsx",
+        .prototype = "oii",
         .translate = translate_ldstx_s,
         .par = (const uint32_t[]){false, true, false},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "lsxp",
+        .prototype = "omi",
         .translate = translate_ldstx_s,
         .par = (const uint32_t[]){false, false, true},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "lsxu",
+        .prototype = "omi",
         .translate = translate_ldstx_s,
         .par = (const uint32_t[]){false, true, true},
         .op_flags = XTENSA_OP_LOAD,
         .coprocessor = 0x1,
     }, {
         .name = "madd.d",
+        .prototype = "mii",
         .translate = translate_madd_d,
         .coprocessor = 0x1,
     }, {
         .name = "madd.s",
+        .prototype = "mii",
         .translate = translate_madd_s,
         .coprocessor = 0x1,
     }, {
@@ -7331,110 +7869,134 @@ static const XtensaOpcodeOps fpu_ops[] = {
         .coprocessor = 0x1,
     }, {
         .name = "mkdadj.d",
+        .prototype = "mi",
         .translate = translate_mkdadj_d,
         .coprocessor = 0x1,
     }, {
         .name = "mkdadj.s",
+        .prototype = "mi",
         .translate = translate_mkdadj_s,
         .coprocessor = 0x1,
     }, {
         .name = "mksadj.d",
+        .prototype = "oi",
         .translate = translate_mksadj_d,
         .coprocessor = 0x1,
     }, {
         .name = "mksadj.s",
+        .prototype = "oi",
         .translate = translate_mksadj_s,
         .coprocessor = 0x1,
     }, {
         .name = "mov.d",
+        .prototype = "oi",
         .translate = translate_mov_d,
         .coprocessor = 0x1,
     }, {
         .name = "mov.s",
+        .prototype = "oi",
         .translate = translate_mov_s,
         .coprocessor = 0x1,
     }, {
         .name = "moveqz.d",
+        .prototype = "mii",
         .translate = translate_movcond_d,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .coprocessor = 0x1,
     }, {
         .name = "moveqz.s",
+        .prototype = "mii",
         .translate = translate_movcond_s,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .coprocessor = 0x1,
     }, {
         .name = "movf.d",
+        .prototype = "mii",
         .translate = translate_movp_d,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .coprocessor = 0x1,
     }, {
         .name = "movf.s",
+        .prototype = "mii",
         .translate = translate_movp_s,
         .par = (const uint32_t[]){TCG_COND_EQ},
         .coprocessor = 0x1,
     }, {
         .name = "movgez.d",
+        .prototype = "mii",
         .translate = translate_movcond_d,
         .par = (const uint32_t[]){TCG_COND_GE},
         .coprocessor = 0x1,
     }, {
         .name = "movgez.s",
+        .prototype = "mii",
         .translate = translate_movcond_s,
         .par = (const uint32_t[]){TCG_COND_GE},
         .coprocessor = 0x1,
     }, {
         .name = "movltz.d",
+        .prototype = "mii",
         .translate = translate_movcond_d,
         .par = (const uint32_t[]){TCG_COND_LT},
         .coprocessor = 0x1,
     }, {
         .name = "movltz.s",
+        .prototype = "mii",
         .translate = translate_movcond_s,
         .par = (const uint32_t[]){TCG_COND_LT},
         .coprocessor = 0x1,
     }, {
         .name = "movnez.d",
+        .prototype = "mii",
         .translate = translate_movcond_d,
         .par = (const uint32_t[]){TCG_COND_NE},
         .coprocessor = 0x1,
     }, {
         .name = "movnez.s",
+        .prototype = "mii",
         .translate = translate_movcond_s,
         .par = (const uint32_t[]){TCG_COND_NE},
         .coprocessor = 0x1,
     }, {
         .name = "movt.d",
+        .prototype = "mii",
         .translate = translate_movp_d,
         .par = (const uint32_t[]){TCG_COND_NE},
         .coprocessor = 0x1,
     }, {
         .name = "movt.s",
+        .prototype = "mii",
         .translate = translate_movp_s,
         .par = (const uint32_t[]){TCG_COND_NE},
         .coprocessor = 0x1,
     }, {
         .name = "msub.d",
+        .prototype = "mii",
         .translate = translate_msub_d,
         .coprocessor = 0x1,
     }, {
         .name = "msub.s",
+        .prototype = "mii",
         .translate = translate_msub_s,
         .coprocessor = 0x1,
     }, {
         .name = "mul.d",
+        .prototype = "oii",
         .translate = translate_mul_d,
         .coprocessor = 0x1,
     }, {
         .name = "mul.s",
+        .prototype = "oii",
         .translate = translate_mul_s,
         .coprocessor = 0x1,
     }, {
         .name = "neg.d",
+        .prototype = "oi",
         .translate = translate_neg_d,
         .coprocessor = 0x1,
     }, {
         .name = "neg.s",
+        .prototype = "oi",
         .translate = translate_neg_s,
         .coprocessor = 0x1,
     }, {
@@ -7447,93 +8009,111 @@ static const XtensaOpcodeOps fpu_ops[] = {
         .coprocessor = 0x1,
     }, {
         .name = "oeq.d",
+        .prototype = "oii",
         .translate = translate_compare_d,
         .par = (const uint32_t[]){COMPARE_OEQ},
         .coprocessor = 0x1,
     }, {
         .name = "oeq.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_OEQ},
         .coprocessor = 0x1,
     }, {
         .name = "ole.d",
+        .prototype = "oii",
         .translate = translate_compare_d,
         .par = (const uint32_t[]){COMPARE_OLE},
         .coprocessor = 0x1,
     }, {
         .name = "ole.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_OLE},
         .coprocessor = 0x1,
     }, {
         .name = "olt.d",
+        .prototype = "oii",
         .translate = translate_compare_d,
         .par = (const uint32_t[]){COMPARE_OLT},
         .coprocessor = 0x1,
     }, {
         .name = "olt.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_OLT},
         .coprocessor = 0x1,
     }, {
         .name = "rfr",
+        .prototype = "oi",
         .translate = translate_rfr_s,
         .coprocessor = 0x1,
     }, {
         .name = "rfrd",
+        .prototype = "oi",
         .translate = translate_rfr_d,
         .coprocessor = 0x1,
     }, {
         .name = "round.d",
+        .prototype = "oi",
         .translate = translate_ftoi_d,
         .par = (const uint32_t[]){float_round_nearest_even, false},
         .coprocessor = 0x1,
     }, {
         .name = "round.s",
+        .prototype = "oi",
         .translate = translate_ftoi_s,
         .par = (const uint32_t[]){float_round_nearest_even, false},
         .coprocessor = 0x1,
     }, {
         .name = "rur.fcr",
+        .prototype = "o",
         .translate = translate_rur,
         .par = (const uint32_t[]){FCR},
         .coprocessor = 0x1,
     }, {
         .name = "rur.fsr",
+        .prototype = "o",
         .translate = translate_rur_fpu_fsr,
         .coprocessor = 0x1,
     }, {
         .name = "sdi",
+        .prototype = "ii",
         .translate = translate_ldsti_d,
         .par = (const uint32_t[]){true, true, false},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "sdip",
+        .prototype = "im",
         .translate = translate_ldsti_d,
         .par = (const uint32_t[]){true, false, true},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "sdiu",
+        .prototype = "im",
         .translate = translate_ldsti_d,
         .par = (const uint32_t[]){true, true, true},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "sdx",
+        .prototype = "iii",
         .translate = translate_ldstx_d,
         .par = (const uint32_t[]){true, true, false},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "sdxp",
+        .prototype = "imi",
         .translate = translate_ldstx_d,
         .par = (const uint32_t[]){true, false, true},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "sdxu",
+        .prototype = "imi",
         .translate = translate_ldstx_d,
         .par = (const uint32_t[]){true, true, true},
         .op_flags = XTENSA_OP_STORE,
@@ -7548,133 +8128,159 @@ static const XtensaOpcodeOps fpu_ops[] = {
         .coprocessor = 0x1,
     }, {
         .name = "ssi",
+        .prototype = "ii",
         .translate = translate_ldsti_s,
         .par = (const uint32_t[]){true, true, false},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "ssip",
+        .prototype = "im",
         .translate = translate_ldsti_s,
         .par = (const uint32_t[]){true, false, true},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "ssiu",
+        .prototype = "im",
         .translate = translate_ldsti_s,
         .par = (const uint32_t[]){true, true, true},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "ssx",
+        .prototype = "iii",
         .translate = translate_ldstx_s,
         .par = (const uint32_t[]){true, true, false},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "ssxp",
+        .prototype = "imi",
         .translate = translate_ldstx_s,
         .par = (const uint32_t[]){true, false, true},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "ssxu",
+        .prototype = "imi",
         .translate = translate_ldstx_s,
         .par = (const uint32_t[]){true, true, true},
         .op_flags = XTENSA_OP_STORE,
         .coprocessor = 0x1,
     }, {
         .name = "sub.d",
+        .prototype = "oii",
         .translate = translate_sub_d,
         .coprocessor = 0x1,
     }, {
         .name = "sub.s",
+        .prototype = "oii",
         .translate = translate_sub_s,
         .coprocessor = 0x1,
     }, {
         .name = "trunc.d",
+        .prototype = "oi",
         .translate = translate_ftoi_d,
         .par = (const uint32_t[]){float_round_to_zero, false},
         .coprocessor = 0x1,
     }, {
         .name = "trunc.s",
+        .prototype = "oi",
         .translate = translate_ftoi_s,
         .par = (const uint32_t[]){float_round_to_zero, false},
         .coprocessor = 0x1,
     }, {
         .name = "ueq.d",
+        .prototype = "oii",
         .translate = translate_compare_d,
         .par = (const uint32_t[]){COMPARE_UEQ},
         .coprocessor = 0x1,
     }, {
         .name = "ueq.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_UEQ},
         .coprocessor = 0x1,
     }, {
         .name = "ufloat.d",
+        .prototype = "oi",
         .translate = translate_float_d,
         .par = (const uint32_t[]){true},
         .coprocessor = 0x1,
     }, {
         .name = "ufloat.s",
+        .prototype = "oi",
         .translate = translate_float_s,
         .par = (const uint32_t[]){true},
         .coprocessor = 0x1,
     }, {
         .name = "ule.d",
+        .prototype = "oii",
         .translate = translate_compare_d,
         .par = (const uint32_t[]){COMPARE_ULE},
         .coprocessor = 0x1,
     }, {
         .name = "ule.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_ULE},
         .coprocessor = 0x1,
     }, {
         .name = "ult.d",
+        .prototype = "oii",
         .translate = translate_compare_d,
         .par = (const uint32_t[]){COMPARE_ULT},
         .coprocessor = 0x1,
     }, {
         .name = "ult.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_ULT},
         .coprocessor = 0x1,
     }, {
         .name = "un.d",
+        .prototype = "oii",
         .translate = translate_compare_d,
         .par = (const uint32_t[]){COMPARE_UN},
         .coprocessor = 0x1,
     }, {
         .name = "un.s",
+        .prototype = "oii",
         .translate = translate_compare_s,
         .par = (const uint32_t[]){COMPARE_UN},
         .coprocessor = 0x1,
     }, {
         .name = "utrunc.d",
+        .prototype = "oi",
         .translate = translate_ftoi_d,
         .par = (const uint32_t[]){float_round_to_zero, true},
         .coprocessor = 0x1,
     }, {
         .name = "utrunc.s",
+        .prototype = "oi",
         .translate = translate_ftoi_s,
         .par = (const uint32_t[]){float_round_to_zero, true},
         .coprocessor = 0x1,
     }, {
         .name = "wfr",
+        .prototype = "oi",
         .translate = translate_wfr_s,
         .coprocessor = 0x1,
     }, {
         .name = "wfrd",
+        .prototype = "oii",
         .translate = translate_wfr_d,
         .coprocessor = 0x1,
     }, {
         .name = "wur.fcr",
+        .prototype = "i",
         .translate = translate_wur_fpu_fcr,
         .par = (const uint32_t[]){FCR},
         .coprocessor = 0x1,
     }, {
         .name = "wur.fsr",
+        .prototype = "i",
         .translate = translate_wur_fpu_fsr,
         .coprocessor = 0x1,
     },
-- 
2.47.3


