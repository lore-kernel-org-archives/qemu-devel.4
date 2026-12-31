Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE15606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=XzKrevtE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjNIH-0001Qi-Uc; Thu, 31 Dec 2026 16:02:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjNIF-0001Q5-P2; Thu, 31 Dec 2026 16:02:39 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.55])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjNI6-0002pR-2L; Thu, 31 Dec 2026 16:02:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798750940;
 bh=Mc3iCollX9KtGXdyY6bbLKQv1c+YS/TgqYy6iEww3VY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=XzKrevtEPPGRXakVlp6mZ0yAKotxHD9mRDfy8k706MekCkzSy9bl3MSigxn/EKPzD
 D2/+CRgozqRKbyxBqkxcSEF2kQ6+7eQ79cyU++rp0vKhZ2x6HS5TQiV2C2PNBwaTZg
 NYl9TwNPO2zHq4+XnfbTcSNSgv5vubP6/s2UNudU=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 90B2843; Fri, 01 Jan 2027 05:02:16 +0800
X-QQ-mid: xmsmtpt1798750936t5iaclh28
Message-ID: <tencent_3C0E6E670041A373009A915EA855044DB507@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznkO9M2CZlXeIgVi7mwrGGn/0+gn5lDACpxQ4/L948hlRoGjHVun
 S6QLbXmt2+CCWYJuAQn2+SbQgNUd9dD38Zr8FZOqZBf9QHXAT28wkwXkd2vsKnSgmzeE62IgdIfN
 UELr2f+WSIPog2J+RAvvYq+Uxc9E/gKcLYJ/7FiV2vfx5uZtgtthuCzHNbiB1kFvZArNFyVM+xcn
 Nyo3Pny19yFzkWkVuu0BQdanYlBIkNspw67yblqDhgS/BERuSjvUMx2/vby+lZbiIwaWVVyotESg
 jWbmOH+ksBqYerGXtGZj/NO8J53BlMP9wCKlOD7sBA+A5pbeBEUKjdQ840quibdlsAyi5AGHGc8e
 Q9H3WzdS39vgw5Be7Ptl+LEf6ygEFGCu08dR4c4jF6Qn+/kB3vczsNz8VcHxkKWwS1wci1rr2V2V
 JneE5yvgpncDQY5TNy5MxpZ9eSmUkXRl2Y3E9JLELMHWKFLjf3lldUKs888WnRWfmXjxXbaviarr
 6M7UXszjKXWoWVBSA70IPF7SqMREWftFnaXmRwEIqapZJARR+h00gZuJzNDApnwTKuelg+98fGYf
 /jOtCqGr9tsJ6u88HH6ZOPqr0flnj1VyITPJrWX/om92+uAOpbdha/l3Li83l3VAcjxy3K51sDoP
 JJo9VRB7xdQbQQ3hCXUo8/PL1ROsqms8tXA1XA/Uq3o8/Zovxeq/04gLLhD8s2o2mV5oyPqeZLC5
 MaVYXjm4GQFx4xQwi77rgLz9Dn/VJcfvl+rNfdNV455rHO6e3WGABP4DNKTQAZtNxvRoDedjDDSQ
 hrvqqZASQQAulmIpezjDzfYQ86HgvvFbBncFs3i1zKq4t9EiprcNVOHg/uILVzDfvrz/o7ewzwzU
 hDDmRCyZF4p//5XQj8zDm9tAdogXQ1SW7zNCT7sZIJc5BiA6R9xshhJ5ARv1ibFpAvErreAxvgqo
 s1cwp3mcZagY1GbN+sjzMd5SHES1scGIYnIboFBbxlmVMEFQGT2aSVo7f1u2LRt+h6Jr9sLU9Bch
 YKvHRbNNSqo3Ab+AbQvcBHV7qxm7mQTdjTBBDOsQBGSKtLpvm2y456qiyWkXyUIRfxv8QAXfdRo3
 hBvpFXMwm0QyY9cp0NjdM1If9tr1hCxywSLYK4
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-USESPAMBG: true
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: peter.maydell@linaro.org
Subject: [PATCH 1/4] target/arm: Check MTE tags for SVE accesses in user mode
Date: Thu, 31 Dec 2026 16:02:13 -0500
X-OQ-MSGID: <20261231210216.4046631-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_0D0E07E72E41E873311A875EACD55E4D9507@qq.com>
References: <tencent_0D0E07E72E41E873311A875EACD55E4D9507@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.55;
 envelope-from=quintin.kong@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: 49
X-Spam_score: 4.9
X-Spam_bar: ++++
X-Spam_report: (4.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_PBL=3.335, RCVD_IN_SBL_CSS=3.335, RCVD_IN_XBL=0.375,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

In user mode, predicated SVE and SME loads and stores never check the MTE
tags, so an access with a wrong tag does not fault.

The reason is that sve_probe_page() looks for the page flags PAGE_ANON
and PAGE_MTE in the result of probe_access_flags(), which holds only TLB
flags. Get the page flags with page_get_flags() instead, but only if the
program uses MTE, because the lookup takes time.

Fixes: 95047cdeb3d6 ("target/arm: Record tagged bit for user-only in sve_probe_page")
AI-used-for: code(partial)
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
 target/arm/tcg/sve_helper.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/sve_helper.c b/target/arm/tcg/sve_helper.c
index c296fc8..8650063 100644
--- a/target/arm/tcg/sve_helper.c
+++ b/target/arm/tcg/sve_helper.c
@@ -6054,8 +6054,13 @@ bool sve_probe_page(SVEHostPage *info, bool nofault, CPUARMState *env,
 
 #ifdef CONFIG_USER_ONLY
     memset(&info->attrs, 0, sizeof(info->attrs));
-    /* Require both ANON and MTE; see allocation_tag_mem(). */
-    info->tagged = (flags & PAGE_ANON) && (flags & PAGE_MTE);
+    info->tagged = false;
+    /* Tags are only checked if TCF0 is not 0. */
+    if (env->cp15.sctlr_el[1] & SCTLR_TCF0) {
+        /* Require both ANON and MTE; see allocation_tag_mem(). */
+        flags = page_get_flags(addr);
+        info->tagged = (flags & PAGE_ANON) && (flags & PAGE_MTE);
+    }
 #else
     info->attrs = full->attrs;
     info->tagged = full->extra.arm.pte_attrs == 0xf0;
-- 
2.43.0


