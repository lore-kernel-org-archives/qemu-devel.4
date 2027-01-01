Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF1E606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 01:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=qLy2THp/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjRJX-0007Ps-OO; Thu, 31 Dec 2026 20:20:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjRJT-0007M8-Sx; Thu, 31 Dec 2026 20:20:11 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.47])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjRJP-0001Qb-2Q; Thu, 31 Dec 2026 20:20:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798766398;
 bh=gBkjOlreovhHwx84bwnJFDGS7XwQBuVRq9LAL35M4vc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=qLy2THp/S6zoRuuqTPfXFk90749D7jPfpt15bIjgXFdeWR4VI+sl7RdJETLJJbaws
 UfrEduOgecvJj+sb+LMMJ+BCDnFAGvLQcUBzMQi3SUXLrQHZGRlFuILV55T/r7WRMX
 88RHjZxvEU2Dsbt1VKoIdMiKBf0OfjgnKjxrv32c=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 4F4A7AA6; Fri, 01 Jan 2027 09:19:52 +0800
X-QQ-mid: xmsmtpt1798766395twfeaby54
Message-ID: <tencent_D380347DBD73ABCB9A581D32CECD82B5E708@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnL9fGEdd9lK7RdEaBFH56Trn2W/hfMi8ZRYol4XVNyWVbbQRdrYa
 Rey0y/b83+N9Q9p2M+OIhhy8tSgK16j8wM+tFOYmBsrfc+qcexAI/Pzqx8npP7h0001SUk+kobET
 0VEZHKwme1puxBa0uS9fj8A8j1myIo4jQp5A0GkbknLpCpVE0UbsLtRw8NdkmzvDAfRaBaHeoO3W
 F9oAz9w6SxDAD4tK2fY6a8tfTXmADVawxyAqY9F1AKv+lJQCd/2+ZQsYwQ0XrjGHv5lFn/aC6wk9
 mrKp6YaiLQPJtx73oLF5Ol9sI5wg+HQUIKNh8yRAyVigm0y3b9lJm6573OijqF5Y+2Y3tXHUMOSx
 dx3/dqYks71mHUbNo3/u6/WORnF/3rgToFI20wEaHVrmB9qU529gb1LgrEYBedvnOR26oHDlBWZR
 hg/1uS+/ca3tra7YcxV1XyOSk/gQpM2l4zHVDvXCBDMje2SLF4AR+X3nrXhtrjgJUN7IrSm6UAaR
 tusaMz0o6xcK7wjBThGBE0L7lCIH8lPTlWLt+Mud6UtgnT8nkwesrZbo38pFOdwkqzIv0sqqN/kP
 Z4z/VWLKdNgTOwYuYPbdihcbSD6C1wRDFJyTuAyTd9SaSqy6HyQRq4SSDIDcFRJpSMPySUkrQ2uM
 PemiQ2ImkRYpEpayCiCmFi4DFGZAJYlTHpI6l60pb0eC7/aeerqcQwbI1lO2T4jIOp1oGgIu3puO
 UNsa/vArQMfLseuMqtzcJR2URGkWubNqtenTkEgcpGqzSm+Ir5zGppPYVindLXQuvS3zzCuNUi6n
 9p5FOS7c8LexI37XttkMiHcR57sefvXInzG1CRZip4tL2yrcnvhRIH8cDFPRtLaHvzIW7i4D73AV
 GW6gYzvD0mDsDHjsLZ/0cWzzl53sLI8KwGScjDPmKrqCj/96E+buzFlvwc6nmisAHgEmC3Q2Kvc3
 rbhLB8w2V0wTsr2tk8MYI21OIehAPMG6tlGQgY92RXyqsKeRoCE/YHRC1QQSGZX1gza32zEH7Vpy
 +25d4Xb45a0Uv6MO+9npEAOuFDi0n7mF5ykoJV59F7zGW5YFlKwVP3W+8gm0zckrM+JoID6uPY4U
 mIqUScyQJkziOFihb92AAOZ2uq9CzeFYzyKK7t
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: peter.maydell@linaro.org
Subject: [PATCH 2/3] target/arm: Reject MRRC with PC as a destination
Date: Thu, 31 Dec 2026 20:19:51 -0500
X-OQ-MSGID: <20270101011952.3778996-2-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_A8C9AB259ADA1DB5CE278225E7C8345ABD08@qq.com>
References: <tencent_A8C9AB259ADA1DB5CE278225E7C8345ABD08@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.47;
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

MRRC reads a 64-bit system register into two registers. When one of the
two is PC, QEMU can abort. For example, with -cpu max, this instruction
reads the cycle counter into r1 and PC:

  mrrc p15, 0, r1, pc, c9

  translate.c:266: gen_pc_plus_diff: Assertion `s->pc_save != -1' failed.

The translation block is terminated after reading the counter, and for
that QEMU needs the old PC value, which is already overwritten.

PC as either register is UNPREDICTABLE, so treat it as undefined, for
every system register. This covers the A32 and the T32 encoding.

AI-used-for: code(partial)
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
 target/arm/tcg/translate.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/target/arm/tcg/translate.c b/target/arm/tcg/translate.c
index 5be7c18..59cbc98 100644
--- a/target/arm/tcg/translate.c
+++ b/target/arm/tcg/translate.c
@@ -2406,6 +2406,11 @@ static bool trans_MRRC(DisasContext *s, arg_MRRC *a)
     if (!valid_cp(s, a->cp)) {
         return false;
     }
+    /* Rt or Rt2 == PC is UNPREDICTABLE; we UNDEF. */
+    if (a->rt == 15 || a->rt2 == 15) {
+        unallocated_encoding(s);
+        return true;
+    }
     do_coproc_insn(s, a->cp, true, a->opc1, 0, a->crm, 0,
                    true, a->rt, a->rt2);
     return true;
-- 
2.43.0


