Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2CD606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IBT8XRaw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjAKe-0001EQ-QY; Thu, 31 Dec 2026 02:12:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cui.tao@linux.dev>) id 1xjAKc-0001DV-91
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 02:12:14 -0500
Received: from out-215.mta1.migadu.com ([2001:41d0:203:375::d7])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <cui.tao@linux.dev>) id 1xjAKZ-0004eE-HZ
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 02:12:14 -0500
X-Envelope-To: qemu-devel@nongnu.org
DKIM-Signature: a=rsa-sha256; bh=eLfnOmprafTVRHCT6YKZ29PS6YDwoZ2EnZBctSXMwIo=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798701128; v=1; x=1799305928;
 b=IBT8XRaw+KA8YdHMP0hoKGO+SZpbjtF4NMlPR6uYJu1xm5ubV6/rUKJZc2w/uM6GPLbYvomV
 +R064VkYZqnmU8OCVpZK4IrSI+NoyLoPti5oCqxdR5Q13CzzqDMiZCJSCiAHT39bCBhhO55+THl
 4qw5/oTjVyfLmcJR/PZz2eC8=
X-Envelope-To: qemu-devel@nongnu.org
Received: by smtp.migadu.com with ESMTPS id 19fa8ca8761d8532;
 Thu, 31 Dec 2026 07:12:08 +0000
X-Mizu-Trace-ID: 19fa8ca8761d8532
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: Bibo Mao <maobibo@loongson.cn>
Cc: Tao Cui <cuitao@kylinos.cn>, Song Gao <17746591750@163.com>,
 Xianglai Li <lixianglai@loongson.cn>, SignKirigami <prcups@krgm.moe>,
 Hengyu Yu <yuhengyu25@mails.ucas.ac.cn>, qemu-devel@nongnu.org
Subject: Re: [PATCH 3/5] target/loongarch: Add definition about guest mmu_idx
Date: Thu, 31 Dec 2026 15:11:55 +0800
Message-ID: <20261231071156.1341291-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230063824.3058159-4-maobibo@loongson.cn>
References: <20261230063824.3058159-1-maobibo@loongson.cn>
 <20261230063824.3058159-4-maobibo@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:41d0:203:375::d7;
 envelope-from=cui.tao@linux.dev; helo=out-215.mta1.migadu.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

> +#define MMU_GUEST_IDX    5
> +#define MMU_GUEST_DA_IDX (MMU_GUEST_IDX * VM_LEVEL1 + MMU_DA_IDX)

With this encoding, guest kernel and user translations will be
cached in the QEMU TLB under MMU indices 5 and 8, respectively.

However, invalidate_tlb_entry() in tcg/tlb_helper.c still
flushes only MMU indices 0 and 3, e.g. via HELPER(invtlb_page_asid)
and the invalidate_tlb() path in HELPER(tlbwr). This could leave
stale guest translations in the QEMU TLB.

Should the bitmap be updated in this series as well, e.g. by
using ALL_MMUIDX_BITS?

Also, the commit message mentions is_guest_mmu_idx(), but I
could not find it in the patch.

Thanks,
Tao

