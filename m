Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B7B606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:11:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi6ix-0007TC-OM; Mon, 28 Dec 2026 04:08:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xi6iu-0007Rw-1s
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 04:08:56 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xi6is-0002Hw-6S
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 04:08:55 -0500
Received: from loongson.cn (unknown [10.40.46.54])
 by gateway (Coremail) with SMTP id _____8BxW_AeJzJreucsAA--.15170S3;
 Mon, 28 Dec 2026 17:08:46 +0800 (CST)
Received: from fedora.loongson.cn (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJBxJs0eJzJrCT5DAA--.27159S2;
 Mon, 28 Dec 2026 17:08:46 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Song Gao <17746591750@163.com>
Cc: Xianglai Li <lixianglai@loongson.cn>, Yemu Lu <luyemu@loongson.cn>,
 qemu-devel@nongnu.org
Subject: [PATCH v2 0/6] target/loongarch: Small enhancement about exception
Date: Mon, 28 Dec 2026 17:10:22 +0800
Message-ID: <20261228091028.2732953-1-maobibo@loongson.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJBxJs0eJzJrCT5DAA--.27159S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7trWrXFWUXFWDKF15GFWrXrc_yoW8Xr1Upr
 y3uryaqF48GFZxZrn3Xa4Yqr909r4xGr42v3Wftry8Cw43Ar1Iqr18ta9agFyUGa4UWr1j
 vF1rAw1UWFy5AacCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUkIb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
 1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv
 67AKxVWxJVW8Jr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxAIw28Icx
 kI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2Iq
 xVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42
 IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY
 6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aV
 CY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU1NBMJUUUUU==
Received-SPF: pass client-ip=114.242.206.163; envelope-from=maobibo@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch set uses the unified API do_raise_exception() to inject
exceptions and loongarch_cpu_do_interrupt() to handle them.

It also adds an exception structure to CPULoongArchState with badv and
flags fields, and moves HW CSR register handling into
loongarch_cpu_do_interrupt() instead of doing it at the exception
injection sites.

---
v1 ... v2:
  1. Solve code confliction problem based on the latest version.
  2. Change do_raise_exception() with static inline function, rather
     than macro method.
---
Bibo Mao (6):
  target/loongarch: Use local variable for exception index
  target/loongarch: Use fallthrough for TLBRET_NOMATCH and
    TLBRET_INVALID
  target/loongarch: Use common do_raise_exception() in
    raise_mmu_exception()
  target/loongarch: Add exception structure to CPULoongArchState
  target/loongarch: Use raise_exception_full() in raise_mmu_exception()
  target/loongarch: Set exception.badv for memory access

 target/loongarch/cpu.h               | 13 ++++++
 target/loongarch/internals.h         |  4 --
 target/loongarch/tcg/fpu_helper.c    |  1 +
 target/loongarch/tcg/op_helper.c     | 24 ++++-------
 target/loongarch/tcg/tcg_cpu.c       | 43 +++++++++++++++----
 target/loongarch/tcg/tcg_loongarch.h | 13 ++++++
 target/loongarch/tcg/tlb_helper.c    | 63 +++++++++++-----------------
 target/loongarch/tcg/vec_helper.c    |  1 +
 8 files changed, 95 insertions(+), 67 deletions(-)

-- 
2.54.0


