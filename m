Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79273606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 04:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZZIjtG1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xikpv-0000Me-4J; Tue, 29 Dec 2026 22:58:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikpu-0000ML-08
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:50 -0500
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikps-0003V9-D8
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:49 -0500
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so8087837c88.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 19:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798603127; x=1799207927; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rjM38PkgbKTuaRdYZ6ZIwGpbmRKly2u9PzZ/IifG+po=;
 b=EZZIjtG1B83Eb44FdYlm4ptWJRrX1JDLwCTPmxeIvSqS25e6seAnAGTvsyuTxH5Mrx
 mb191dOE9g0FbCfinoHtys0VQN09JmCbK8X4OGB28k5FtIyF4P+QQ6mJSuAZ1ATVRQ1p
 834lxLf6sVkZWn/sznAw7tU1sUwu1kzKOYoUTpCM4gPruuegaYWwjrTt/9mYh+etgoKw
 mA5RKogh1Wsv/oMczlMGHXn0mg39VgA8OF3Lt5N55qK5OV8349t8H34Uepw7BGrUOEoD
 N4yION1dhXTWe1SQ/nV6ExEcpzpArIGqaSAapbDiI2jRk9e2qFxGm2ChSoQiHXa6ZXXU
 t9Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798603127; x=1799207927;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rjM38PkgbKTuaRdYZ6ZIwGpbmRKly2u9PzZ/IifG+po=;
 b=zG+iEML3RTXvKxnCQJngu8tJgsKD7pF/Yj01X/EKmvzU0dHHSnjc9sHDFnchl/2Mq7
 J6ppBa2DgBKBYSkaqPfDbidccZYwWsdkRaA7dtc3q9D5jKdhpcs9W7MLanV+LG9KHaCM
 G0WgGfsHIkhdCnE7Uyd0Dt4SSLawRVeGsCiKASk6lwips/+1UR9T0v9rqrpZv+ziQCsH
 e/NN6KlUAxXhFt6WQPyRY6GrKylUflkuS+P9gLn+tIkg2VBAyHipE6YKqdoBQg1p1QeD
 GmyXzcw43bMerMpsy/3CwQhMHHalsV9PIrlNYwFhdaumbkPqSD0J4se90lEDwwzfBb6+
 b83w==
X-Gm-Message-State: AB4q+uEEXp6PbmwkHB1AwswrbkOQ3fraMscOV0HPakNNUZ3qX8D29/Fe
 iDNl7SAgVff+CZuyRhUd8Neez6sjsatpdYEyym7Wr8Jq2tvgkjMxhQSbNGkW/Q==
X-Gm-Gg: AZFdTZdW3IaUeOz3x99ILXcpdr/gYrbMR/ysthGr7RgJmmF7TOTuNg3pJozA3DUUK2b
 kwywOw+SdGe2h9lY8t/OBf4HB4Cc42yD1lYBeLCywACKvzxGoL9NGWL1/1ALhdPtDEfXpbiW5GK
 7lVi+8pMImBK+0/RPzI2q4cPqpnCSf+90mF60e+boW2yAk3gieUd/Nf1VUnJw/5jrRFmRPl1f06
 MEsEJsryPuZEefhHsbNhLzlBrgccHi/zSMgRfVQ/x3AIzZK3CFDpX3c2SLCAzIXmJX5OO0e5ySO
 CKxLBBnfaF4mZlyypbZe7vUjtMDaaZX3tiddrQinVyACFZs3k8Hjq9wPVPNPYxJHpDCXbg/K2dQ
 TtBPfoDNTVa3KbyLe0+ckaijjZ5EW2td7Ka0bALq9S3myvO3uvTE6vCkSqPKA6kTfQGFs23qLlb
 de48B1VSLH535mvisk2jwS9e1Ng6DH86iwtPNARu5GN1tmBcZ9vAUXJmTaMKZF+6Pbv1Yn2conI
 TeFZ6lUhs7/L2hV1+3VNR0WEgWAASq3Aq443GOuECOcmpFbBVy89LdN/HWm6CkuD6lbob2qkBPB
 QBpWOOW+AtXqjGiFKv27haCDRAciD5LGOCk4tKDBxpY1bhy5XOsoO0yeo5X/0zc7zOaaqUinG9C
 G67k9kH6IE+Z0ibkS2q5jG6goKt2FRIw3qim69cgIuVboy3rPiUxFdiNHNbs=
X-Received: by 2002:a05:701b:50:10b0:14a:d8fe:3390 with SMTP id
 a92af1059eb24-1c9b7db11a4mr26448770c88.32.1798603126768; 
 Tue, 29 Dec 2026 19:58:46 -0800 (PST)
Received: from octofox.hsd1.ca.comcast.net
 ([2601:647:4d7e:c9e0:7e96:f111:eed0:93b1])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm92819138c88.12.2026.12.29.19.58.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 19:58:46 -0800 (PST)
From: Max Filippov <jcmvbkbc@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Max Filippov <jcmvbkbc@gmail.com>
Subject: [PATCH 1/5] target/xtensa: fix boolean register use in
 translate_compare_*
Date: Tue, 29 Dec 2026 19:58:12 -0800
Message-ID: <20261230035817.4057284-2-jcmvbkbc@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
References: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122d;
 envelope-from=jcmvbkbc@gmail.com; helo=mail-dl1-x122d.google.com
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

translate_compare_* are only supposed to write to the result boolean
register, but since all of its bits are packed into a single SR, it must
first read it. To avoid violating the inout register constraints of the
opcodes that use this translation function read the value from the .out
field of the argument.

This implementation is broken if multiple operations on different boolean
registers are packed into a single instruction.

Signed-off-by: Max Filippov <jcmvbkbc@gmail.com>
---
 target/xtensa/translate.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/target/xtensa/translate.c b/target/xtensa/translate.c
index 175fd4b5cfc2..686010acce75 100644
--- a/target/xtensa/translate.c
+++ b/target/xtensa/translate.c
@@ -6283,8 +6283,8 @@ static void translate_compare_d(DisasContext *dc, const OpcodeArg arg[],
     TCGv_i32 set_br = tcg_temp_new_i32();
     TCGv_i32 clr_br = tcg_temp_new_i32();
 
-    tcg_gen_ori_i32(set_br, arg[0].in, 1 << arg[0].imm);
-    tcg_gen_andi_i32(clr_br, arg[0].in, ~(1 << arg[0].imm));
+    tcg_gen_ori_i32(set_br, arg[0].out, 1 << arg[0].imm);
+    tcg_gen_andi_i32(clr_br, arg[0].out, ~(1 << arg[0].imm));
 
     helper[par[0]](res, tcg_env, arg[1].in, arg[2].in);
     tcg_gen_movcond_i32(TCG_COND_NE,
@@ -6311,8 +6311,8 @@ static void translate_compare_s(DisasContext *dc, const OpcodeArg arg[],
     TCGv_i32 set_br = tcg_temp_new_i32();
     TCGv_i32 clr_br = tcg_temp_new_i32();
 
-    tcg_gen_ori_i32(set_br, arg[0].in, 1 << arg[0].imm);
-    tcg_gen_andi_i32(clr_br, arg[0].in, ~(1 << arg[0].imm));
+    tcg_gen_ori_i32(set_br, arg[0].out, 1 << arg[0].imm);
+    tcg_gen_andi_i32(clr_br, arg[0].out, ~(1 << arg[0].imm));
 
     get_f32_i2(arg, arg32, 1, 2);
     helper[par[0]](res, tcg_env, arg32[1].in, arg32[2].in);
-- 
2.47.3


