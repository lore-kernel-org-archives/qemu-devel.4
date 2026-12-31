Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9F8606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CKmzr7sh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjAUE-0005qn-31; Thu, 31 Dec 2026 02:22:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cui.tao@linux.dev>) id 1xjAU4-0005q2-7K
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 02:22:04 -0500
Received: from out-122.mta1.migadu.com ([2001:41d0:203:375::7a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <cui.tao@linux.dev>) id 1xjAU1-0006rJ-8a
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 02:21:59 -0500
X-Envelope-To: qemu-devel@nongnu.org
DKIM-Signature: a=rsa-sha256; bh=XXwUf06UyXwYBjrY9kJVh8cnCEY3iOQdqXrdpOjzKyU=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798701714; v=1; x=1799306514;
 b=CKmzr7shWonB5UXgz8N1i32oFinAH7ASfr1aOuclLq+MZWNbJ18mMOrXHLAYtb7A/3ETneMA
 R+TKf9Kbp53NAs8Ogj8yWPLgGPe8fmyabWFW5Zyi8vY7hYNjxCL7JelHpA6O+qlHM6KAfqkCvtm
 BcAs12EN3MU2gQlIzRqpOk0c=
X-Envelope-To: qemu-devel@nongnu.org
Received: by smtp.migadu.com with ESMTPS id dfd067e6b162dc9a;
 Thu, 31 Dec 2026 07:21:54 +0000
X-Mizu-Trace-ID: dfd067e6b162dc9a
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: Bibo Mao <maobibo@loongson.cn>
Cc: Tao Cui <cuitao@kylinos.cn>, Song Gao <17746591750@163.com>,
 Xianglai Li <lixianglai@loongson.cn>, SignKirigami <prcups@krgm.moe>,
 qemu-devel@nongnu.org
Subject: Re: [PATCH 5/5] target/loongarch: Apply mmu_idx_to_plv with
 get_physical_address()
Date: Thu, 31 Dec 2026 15:21:41 +0800
Message-ID: <20261231072143.1345808-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230063824.3058159-6-maobibo@loongson.cn>
References: <20261230063824.3058159-1-maobibo@loongson.cn>
 <20261230063824.3058159-6-maobibo@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:41d0:203:375::7a;
 envelope-from=cui.tao@linux.dev; helo=out-122.mta1.migadu.com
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

Hi Bibo,

> +            vm_level -= 1;
> +            mmu_idx = mk_mmu_idx(vm_level, MMU_KERNEL_IDX);

The adjusted mmu_idx is local to get_physical_address().
On a TLB miss or when a walk is needed to update the A/D bits,
loongarch_cpu_tlb_fill() still passes the original
MMU_GUEST_DA_IDX to loongarch_ptw(),
which selects the guest page tables and uses MMU_GUEST_DA_IDX
again for the page table accesses.

I tested this by forcing VM_LEVEL1 after CPU reset and setting
CSR_PWCH.HPTW_EN in the guest CSR state. The first instruction
fetch triggered recursive page table walks with mmu_idx = 9,
eventually causing a stack overflow and a segfault in
qemu-system-loongarch64.

Should we track the effective mmu_idx for the page table walk
separately from the original one used by tlb_set_page()?

Also, plv remains MMU_DA_IDX here, making the DMW permission
mask zero. Is bypassing the root DMWs intentional? If so, a
short comment would help.

Thanks,
Tao

