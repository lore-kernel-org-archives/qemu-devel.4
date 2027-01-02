Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461C8606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lI2IJKan
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZW-0008T6-Uz; Sat, 02 Jan 2027 04:38:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYw-0007yU-BC
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:10 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYu-0000PQ-LM
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:09 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1d6231bbce7so1192242c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882687; x=1799487487;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YFVOEah1gwy8cPD62RysB0ESM/a73y91xaeZjHcPhyI=;
 b=lI2IJKann1ANoH1HkWvTLbN8GC7swnUURu9mzazqW6+y3RkA+vzl3CawgpSmPu6tWM
 m0Se9y4hG+0UYRR+VC6K4nGtFT7hpbit87yuH3XpzF3j0rLVa5wyxrsgNWZQgIiEjDFq
 Z2SGpWeE5erpqhSlu29d2WdqCaG1AKHFsPx4dJ9drDimghb6PSA44oECXkbw6+gS26lF
 PB3Se4XJVH1szvkzbcdb3yhMP+UEVfZsuSN+pWfZZhmqdMOExKJPL4ZZ+pnDcgy82uU2
 vfGqP6IFfxufiehGewPZdinutw/j7kxcioCczdcJEf/gq9Gu5bjsmW6HPNnBmSoXYQbK
 alzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882687; x=1799487487;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YFVOEah1gwy8cPD62RysB0ESM/a73y91xaeZjHcPhyI=;
 b=zR2tBPHWNkQNxsGIVO8/zUTtRaMRvEJoqnlh3J6GAfJbGxsnFNkFwXDIvGgnmkPFR8
 6Zf7L/gR1ioioh3Z+Bn1IQTj/FkzFVUjgySjW8wW851/NW28DSIEqUmqSzJOIeec6HP+
 HxQ8tgt1B4CsHkM5N+ZcN4lGZo6zgCbzp+PoY/zQOkD5ji/61+z2jqa9roZjSmCkud4o
 haSU6oL1Q18Cj8IUoSrBtCnGqpposoI9Mur8TcUjPk7kFlQ6mjyAF0YlvUEAXavIpbGc
 k5+HouM3g7G/w4KsNXHPlBtSKgrKYetiDyIZiKCvEKw+o/tF6UjjoGsnjy97wZ/AyIOE
 yo5A==
X-Gm-Message-State: AB4q+uHSV97KagmJZArVkvxGpFzhF+/oC3A11k512WljKyLWZb5XCI7r
 Q0j6DlWG8JeZSp8LrCn3AOu5p0Tol68T8+DtidDmHP5aaL91SGEH94XhQQ9qlJeXoXd+y96UPja
 hX/HYy3Y=
X-Gm-Gg: AZFdTZfMlzV4ktuODR7iBahyemyEDcHBDfXL4m/OGJqz7zR7cDKV5s5HorSwKbq3kRa
 WtaoftbSf+Vya/gIZ1QUWaVALrw8Pn3A0VTDuTdVIY7UGYu5eByAxIFWuN+4n/j7t7OR8qPrcOJ
 dBcBYvdQRqHfYLiAVYOqfnFQqa8gWfnItcThMJoE8q6YnfsFB6GkBK7Ifb3L+qeRJx6dHXDxE8C
 tX/utJVlkbx18ejPjKvrTeg7cPysddm+5oy/PnFrzZRDQSAfL3KZebMe116DLcZ37zWeVlQL3ww
 ynsb3ccTYjLlhRInzkYYCW1Vm2kp0PRB3iLd2Y28EyzNyn9acITuVFjc6G1mXvI/SZcO0EqmdLo
 spnpsZtoRyJFJhiWgaUGWY2ZRgK6seNaglR0wd+p521rd9VpFRExz5x7kPWDqPxtdqEDp3Ta/vU
 rK1Y+khrrijv/iGpuDp0ixInotcenDyvi8rLOM81hFbobH+ElXnVJdTZa5/M/Zc9tepL3LPLHJW
 BdRxZ1AeFnAYdFkKMZsLsPnZcCbY8aLPvtsoO+PDEq2qHxxAtmr/FoHUTfXhN9/vIx4jc74PgRw
 UdeEFI1VQCsJg10JYmyFjaZahqUfm0unoYR1Fn4ojduW52IEWiqADR8=
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id
 5a478bee46e88-38b2785b111mr54379004eec.11.1798882686859; 
 Sat, 02 Jan 2027 01:38:06 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:06 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 55/88] target/m68k: Do not call tlb_set_page in helper_ptest
Date: Sat,  2 Jan 2027 20:32:26 +1100
Message-ID: <20270102093259.2313570-56-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x122b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

The entire operation of ptest is performed within
get_physical_address as part of ACCESS_PTEST.
There is no need to install the page into softmmu.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/m68k/helper.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/target/m68k/helper.c b/target/m68k/helper.c
index 2d6954b201..b68aff355e 100644
--- a/target/m68k/helper.c
+++ b/target/m68k/helper.c
@@ -1486,7 +1486,6 @@ void HELPER(ptest)(CPUM68KState *env, uint32_t addr, uint32_t is_read)
     hwaddr physical;
     int access_type;
     int prot;
-    int ret;
     target_ulong page_size;
 
     access_type = ACCESS_PTEST;
@@ -1502,14 +1501,7 @@ void HELPER(ptest)(CPUM68KState *env, uint32_t addr, uint32_t is_read)
 
     env->mmu.mmusr = 0;
     env->mmu.ssw = 0;
-    ret = get_physical_address(env, &physical, &prot, addr,
-                               access_type, &page_size);
-    if (ret == 0) {
-        tlb_set_page(env_cpu(env), addr & TARGET_PAGE_MASK,
-                     physical & TARGET_PAGE_MASK,
-                     prot, access_type & ACCESS_SUPER ?
-                     MMU_KERNEL_IDX : MMU_USER_IDX, page_size);
-    }
+    get_physical_address(env, &physical, &prot, addr, access_type, &page_size);
 }
 
 void HELPER(pflush)(CPUM68KState *env, uint32_t addr, uint32_t opmode)
-- 
2.53.0


