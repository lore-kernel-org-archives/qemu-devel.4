Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3527C606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=gexKqEko
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjNII-0001RH-Pi; Thu, 31 Dec 2026 16:02:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjNIF-0001Q6-Sp; Thu, 31 Dec 2026 16:02:39 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.49])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjNI5-0003Nm-W0; Thu, 31 Dec 2026 16:02:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798750945;
 bh=ism/MEWhn5u6Pmi19Kw2g/IxpRHhPLo9D6WUgHsIKgc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=gexKqEkoCeKtLq+NLk9vDB/N+r0n/Y8+Vm2MfJ7iwqbOfw2RiVEMLjCZ5dPyWCXE4
 6qhct2JRf2ITfZZ1ZVlUSo9Qtb272wt6GHdQY/HmG5CtGLbaXDtLRVNXal8VotI5yi
 gsDmbNpHXlboupiGc/XnHTJtW6EtXjPPnWzDPm54=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 90B2843; Fri, 01 Jan 2027 05:02:16 +0800
X-QQ-mid: xmsmtpt1798750941tl55r04sq
Message-ID: <tencent_06A3B76FD55C93B7A3D0394610FCBC904605@qq.com>
X-QQ-XMAILINFO: N6UDzMl5nuyRtj6HmvYhYcVNWK5EheKU1GQcxmNs8HncHiA+vwQDFFqNEP6ynp
 jvSoXCUViPU4f+MYhtDEWrbHf3QEgGa+fu06kdpuDYrZKnPVU9u1bfezwvHJgm086feXxtS4j07l
 EBGE4mO7nsNYEuhxyJ7tEjcxJc04MQNM0Nl91Hk+U6pwQ2O/TU2bYLPEOJoeyLVn3pqKi8cnfOSi
 HkhnOBE0qn3k/zeLyBlc43TnZHMXauMhXIFFlVGbZdxPGfl7qcoBFRXYmDOhnIvCccXPQZWgIUDR
 fjfTyX5QCrLrBATh+ev9un7U8dwRgriCi7oETrRaOv7HCszSlKV9RMDxm8pKlZ7naJUAL1yb5cIE
 A+WK51s+FRbgonZXuGrqnw9azJ9ItKSsxTVxfP8AJiNqftecp2Jsqge7ED0Z2ll4ftXmjMeSINVs
 7WeKsWyfoU7jl284UVtRPqQ8jx5ALNZrWcTXsDBZgtoH9WWntdRwJTaAG82qbQpeQOVOBP+CEWVC
 w9Y1aYmmz1ZgweYiOiYaDZiubXO6V5Ej7hcyQoIbuv839z/ljNxQswlr4K4OQeGP8jQrlBfHX9GS
 +SJJQRN5S2NEdCxSpXivsT19HOLE/o/RUet4FR7yNsh2PWiwplNjgAP1G5MYgNxdLzW9i5hR8vTI
 bAtG7iXxIPCfgogJwz6v9z5XgmN0RkXux4TPt0QSnwnglez1I+FtWoAmSQbDLsEvCvAvCHjdujUA
 4NA6f/qHiAvezlIV2wyrndN+knE2+o1EtVqL80KFbN55J9g8WcrXZYp5oLDUVoWLOuQVDO5V5hrd
 K47/UVTNhELkD1CqXTZCrKPklTVA6PnCX0tuhn1SxecBONmnjd9IlSiM2RdXA9GBCBobeT7vkKfc
 mcthpUUQ5BbZkSb9SQL7+zGpk/zLWkU8oHH54rTHmgEh/FElKWIEQMVZ03dIA6MvcHvq3AW78EkY
 FGuv9UZO3gu9lmZN8uSVRpAVbcEaIxmvCMMZAeWoJGMYcOsxdqpJgqDx5X+jVWq+tmzJajSDN3lz
 S94O7tNiezCvxVgqDSGsGd2Cp5Tw/RGf48dqI/V4cDH/yjzDTz9sdlakugEKyaml5tB40/N2yx+I
 X+tV+z+Ly7CdfulPU=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: peter.maydell@linaro.org
Subject: [PATCH 3/4] target/arm: Check MTE tags for LDAPUR and STLUR
Date: Thu, 31 Dec 2026 16:02:15 -0500
X-OQ-MSGID: <20261231210216.4046631-3-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_0D0E07E72E41E873311A875EACD55E4D9507@qq.com>
References: <tencent_0D0E07E72E41E873311A875EACD55E4D9507@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.49;
 envelope-from=quintin.kong@foxmail.com; helo=xmbghk7.mail.qq.com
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

LDAPUR and STLUR only remove the MTE tag from the address, without
checking it. An access with a wrong tag, for example after the memory was
freed, does not fault.

Use gen_mte_check1(), which checks the tag, as other loads and stores do.

Fixes: 0a405be2b8fd ("target/arm: Add gen_mte_check1")
AI-used-for: code(partial)
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
 target/arm/tcg/translate-a64.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index d2167d1..86fc6e2 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -4409,7 +4409,7 @@ static bool trans_LDAPR_i(DisasContext *s, arg_ldapr_stlr_i *a)
     mop = check_ordered_align(s, a->rn, a->imm, false, mop);
     dirty_addr = read_cpu_reg_sp(s, a->rn, 1);
     tcg_gen_addi_i64(dirty_addr, dirty_addr, a->imm);
-    clean_addr = clean_data_tbi(s, dirty_addr);
+    clean_addr = gen_mte_check1(s, dirty_addr, false, a->rn != 31, mop);
 
     /*
      * Load-AcquirePC semantics; we implement as the slightly more
@@ -4440,7 +4440,7 @@ static bool trans_STLR_i(DisasContext *s, arg_ldapr_stlr_i *a)
     mop = check_ordered_align(s, a->rn, a->imm, true, mop);
     dirty_addr = read_cpu_reg_sp(s, a->rn, 1);
     tcg_gen_addi_i64(dirty_addr, dirty_addr, a->imm);
-    clean_addr = clean_data_tbi(s, dirty_addr);
+    clean_addr = gen_mte_check1(s, dirty_addr, true, a->rn != 31, mop);
 
     /* Store-Release semantics */
     tcg_gen_mb(TCG_MO_ALL | TCG_BAR_STRL);
-- 
2.43.0


