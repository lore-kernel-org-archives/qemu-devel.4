Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834DC606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eibvQOje
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmL-0002AQ-NS; Tue, 29 Dec 2026 06:54:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmK-00029q-Re
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:08 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmJ-0007ix-8r
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:08 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38abd922fc3so9641529eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545245; x=1799150045; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3rKlRtneJCa7oBLnkbQwOrNzzH5Cz8qzUSMVyXIYsVY=;
 b=eibvQOjeMsyDEx1QZo5FoOlyHLX22Y48w8ZV/+nU7+YjGFSxsCZmdMswvGR7lIssk7
 KShTRl7+JlSyRfTf1b6utT7o055wubQo4Z/6lA1e/pOtKeO9wtTL9IORFiCpTdD+8Fwi
 DWGH0Kne1q56JstWCvisPuwnXO6Wl4GYAc/slIZagukT0Zo8DiXHEQMQ4wzkbgs9ymfF
 mC0FeQwP5Mf7MSRE9iyTghFM1bmS2RGjPT73DeaWEWxkpff4Es+qXrM3OxhnVyO5eujU
 S4qVMYEeTJMl1+46dX/i7P49ytrZocQXbYwTXinLP3MbDK1fM/f1P88kOZyFxWUDUi0O
 naYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545245; x=1799150045;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3rKlRtneJCa7oBLnkbQwOrNzzH5Cz8qzUSMVyXIYsVY=;
 b=T1ja/CCJphO+GFccD0exCGTR5QNsbAE5AqoA0pM82ucAQWkkxiTSNGhqTpMJpKPrZq
 bTT0nmSvaSd3gpjDAL8ooPfnukRAXxdjJ6Dlsa7L3vDFsCCNUgv3b0LUUukr/xwbtC4d
 zgo4LcH71zW0m1cdspXgadv9FABEUjHr1MPYvXiev2xMFfxeC9H6ml8F4MS+8bxcp3+9
 BAcVIaRE8pjkPar3tGadDP8pzMmqVno2hPL0YjXLmYRD9s1wNHoAymyzcb7XjKCbC66Y
 v+/ym2xqeuAsT8fGQXoa9SGBHbygueHaxVZdwwDZJYDozz6d2+5slmhcSdaTYZT47Fuc
 QnCA==
X-Gm-Message-State: AB4q+uFUMKqfFhUQSc219baUy92I9hBH8F7jTI619Pkav3ZqUIsrIjf8
 Npuwsr/h8YbS0YjitjeUNxE/Q+ZfkaeGDDUAHj+0mifgF+oJzshJ3JFH7uoRRDwRFokCOth4O+C
 s44sTs38=
X-Gm-Gg: AZFdTZeVc7ZuAnkAlQsblqmYF17ppMrfVlodZzqeN9zCSvWW+o31wcIPGPOjl9Xzo+Z
 LVvzHucVriYwVS3iSAip3vx203LnB2nIWJjVzmnmFSMTmn659dHY8DW7zhPdilEnXlw/Yu9cx4D
 CUSY3TEUuXHOT/18RSNWlHKklFIANh+Clmid+Uplnlt3ph+eR9injg1ZpeKsggsRUOZMqkeKvEj
 gmmyd7TtrxXrvoAHKPPB1DCqMCv1IOTggeFRQKMzodwfFbW6IIArmvNufAlM1OwM+PwxQ4ECXOR
 PugyEVvRQTyXbSwbc5JP8DaQ3/7OouSCDl4T8I429eFXPxUppo44dgVR2DQetTXelyzNA/AuwEj
 IBkAj0nTtHF95XuZO7TFNMaY8w5Fj23qy4Iyf9N8PiaFRP6JxxUoZ6kr8NNHEUKV9UlvB+oJApa
 UxCW8xNiATBWYTOGw6q511AmfIOj4XAPpZk5o2HeWDdDZ7DubSDtOO6JSzbttBIHiYQZwLoZtiw
 1lxJv0kYhK3zMwuYM9eds5gZODBkWCeJdWGKJAwQFN/t8uwzPkMkdxDValmJZy8nC2BSTo6bqGT
 9lhQIorGbXc51DUhfAMzKklNBrc6iIBjkjvAUkVDk7ynHGZ5S2bN
X-Received: by 2002:a05:7300:1157:10b0:38d:1dbc:97ef with SMTP id
 5a478bee46e88-38d1dbcad07mr15916483eec.16.1798545245304; 
 Tue, 29 Dec 2026 03:54:05 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:04 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 18/36] target/or1k: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:55 +1100
Message-ID: <20261229115314.2458236-20-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

TranslationBlock::flags and TCGTBCPUState::flags are now
64-bit, use matching types for the values derived from them.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-13-philmd@mailo.com>
---
 target/or1k/translate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/or1k/translate.c b/target/or1k/translate.c
index e00ef45b9b..e656301642 100644
--- a/target/or1k/translate.c
+++ b/target/or1k/translate.c
@@ -45,7 +45,7 @@
 typedef struct DisasContext {
     DisasContextBase base;
     uint32_t mem_idx;
-    uint32_t tb_flags;
+    uint64_t tb_flags;
     uint32_t delayed_branch;
     uint32_t cpucfgr;
     uint32_t avr;
-- 
2.53.0


