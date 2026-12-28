Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711E7606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=AjsVPm/n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiB3z-0004gf-8O; Mon, 28 Dec 2026 08:46:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiB3K-0004XQ-RN
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 08:46:19 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiB3G-0000Gl-59
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 08:46:16 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so2284739f8f.3
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 05:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798465567; x=1799070367; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G94+jq9uG0tAj49XmmBlCpnjap1AKdRzkgY0ziDLwbI=;
 b=AjsVPm/n4mUhEhAay0IeqPR7UMqBVcKCEThFn2RdjsNptIFsXHEoL7L0GntrozQboO
 xURaA8BftAqAEm04/YoVyXCZmLuRc5LJrYK/0+XjdTQXZwx/Oi4r6+82jHymvdGsvL88
 zG+cv1BSm57/qe23I8QzxTOgFmO7NIG/rKtcQHwuIbZoxZGE3w2Mzxq2+Sm9JoiSFWIr
 tEYXMx/XoUIbJEXo/50aTLp1+7fVl35hdaVQbpVudx2Q1W3XN3eCqpIwngefaOZAFrFh
 IDLWNn8mgg5rSWOLNUxQiJ4eSYVgmbsg7LArqwmuG3sp0344PGfr8I9mlxO1TqwyniCq
 mxpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798465567; x=1799070367;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=G94+jq9uG0tAj49XmmBlCpnjap1AKdRzkgY0ziDLwbI=;
 b=ZHlz08ab6ARY2xVVSIT2aDfBsxAUWcWo5O3rn0aF29zY/71OQbKcqC9JSGWudSMEsz
 LS7X/flkm/XJEWwOzYZSF/n3OaDB0iEJUWfTA58mT46qKmMFUogIVaF5j4VKwINdsZAZ
 sEC5MQrVci2zsQV+C1NvDaIW/3z7t5CXgIcxiJWWkW4/0QsUdeTS12eg5hc4H3poLZIU
 4n0oNNG2/qRGecmc5ddg+lsoyWv185CTDvlDTQTmbKsrfWAb31SAab0SimA8cEcxk17w
 EU6f1QrNgIpI2ncBaasHXzQ0ADpam4q9goFqzltbfXPRNqmjEAni/dtjuU7P1+hGCn5M
 1IYg==
X-Gm-Message-State: AB4q+uGgvbl/n+SXp2Wxlz4cPyprJGX47RYmG87QXD7R4VYPqTiLniDq
 I8NrHkF56OmOZwxCoMomkTOsgxlbocxIxV3ROulOJtEGv+4nigDDFhrXfqe5oqKgiUvwzzoIPzo
 +wunYMfM=
X-Gm-Gg: AZFdTZe2r88IR13OXCuqhUmLuE2t5gRL0V10KrL827YmT4mCeS+5UvJRQ5NPwqXATE3
 0WCxQR/M2cv8a9PnBmBPm9kvH+5HyEj+/DTF63vgJPSJvdMiNhTxIRod7qBpw/GJ+t+IncwYq+2
 Gjq+IeFWnvzIAMoLn8/M40iSUSZgELGntpOvfhN2wt4e++ZXMalBOr4xaOullVfXmTmm7Mj7bKr
 J35cj5AkYVClbDWQ/2xaTWETTvcHM+a5xoDbhm11/E3xzLzcT+PYjGavJOZoAg3z2ppmRyuR9wj
 1s9jEf1/Ug0lPjDNgXJEBbqbSZGvmGpZ6dpvm6cE48MiZP+AC/EY2rGAwWEorhkvOGdptQfcc6I
 wQcgIf6Cy99T3k92RMmA9lbc5PwG0TTE6VopznmQEa5Jeqt0U0PsUMW94+XwArNSLeaG9DIa6+m
 n2r5oyK7vVLYr9RfIwaavVayYKLAac01AXx3oSMnIhmwmr2xv8118QH8+skCc1lZ8RnTyKaGVgH
 NjssKD/GVaIIUfEXuuEjZ7miMQK5NpHREheo4nYMbJtucDeEpvZ/Gsr5X/qwk6KcEfG67ecyxeN
 2D4Aak0WtFOsAaSWiKzjx4e/GhEnxfRYZBbXEsbVTNl38QMz/5dnuIbbOg1F
X-Received: by 2002:a05:6000:3103:b0:4f1:5a9a:73df with SMTP id
 ffacd0b85a97d-4f15a9a7533mr15214272f8f.38.1798465567530; 
 Mon, 28 Dec 2026 05:46:07 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm36981156f8f.52.2026.12.28.05.46.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 05:46:07 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH v2] target/riscv: compare only the low bits of mcontext with
 mhvalue
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Mon, 28 Dec 2026 18:46:04 +0500
Message-ID: <179846556444.917810.3857780492981041568@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

With textra mhselect = 4, the debug spec says the trigger only matches
if the low bits of mcontext/hcontext equal mhvalue. mhvalue is 6 bits
on RV32 and 13 bits on RV64, but with the H extension mcontext is
wider (7 and 14 bits). trigger_textra_match() compares the whole
mcontext with mhvalue, so a trigger does not fire when mcontext has a
bit set above the mhvalue width, even if the low bits match.

Mask mcontext to the mhvalue width before the compare.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5269
Fixes: 6ffe9b666975 ("target/riscv: Add textra matching condition for the triggers")
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
v2: add Fixes tag and Daniel's Reviewed-by.

 target/riscv/tcg/debug.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 988bc81..3e75b0c 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -395,7 +395,7 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
                                  int trigger_index)
 {
     target_ulong textra = env->tdata3[trigger_index];
-    target_ulong mhvalue, mhselect;
+    target_ulong mhvalue, mhselect, mhvalue_mask;
 
     if (type < TRIGGER_TYPE_AD_MATCH || type > TRIGGER_TYPE_AD_MATCH6) {
         /* textra checking is only applicable when type is 2, 3, 4, 5, or 6 */
@@ -406,11 +406,13 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
     case MXL_RV32:
         mhvalue  = get_field(textra, TEXTRA32_MHVALUE);
         mhselect = get_field(textra, TEXTRA32_MHSELECT);
+        mhvalue_mask = MCONTEXT32;
         break;
     case MXL_RV64:
     case MXL_RV128:
         mhvalue  = get_field(textra, TEXTRA64_MHVALUE);
         mhselect = get_field(textra, TEXTRA64_MHSELECT);
+        mhvalue_mask = MCONTEXT64;
         break;
     default:
         g_assert_not_reached();
@@ -422,7 +424,7 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
         break;
     case MHSELECT_MCONTEXT:
         /* Match if the low bits of mcontext/hcontext equal mhvalue. */
-        if (mhvalue != env->mcontext) {
+        if (mhvalue != (env->mcontext & mhvalue_mask)) {
             return false;
         }
         break;
-- 
2.43.7


