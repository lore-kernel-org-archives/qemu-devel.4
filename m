Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60550606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RiZ6fAwO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjAAZ-0005yy-5b; Thu, 31 Dec 2026 02:01:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cui.tao@linux.dev>) id 1xjAAJ-0005xW-JX
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 02:01:38 -0500
Received: from out-64.mta1.migadu.com ([2001:41d0:203:375::40])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <cui.tao@linux.dev>) id 1xjAAF-0001cw-GR
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 02:01:33 -0500
X-Envelope-To: qemu-devel@nongnu.org
DKIM-Signature: a=rsa-sha256; bh=MJGmEyggZW0BwqSNP0+bZBAOt4NGowUeCutESreg0ck=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798700485; v=1; x=1799305285;
 b=RiZ6fAwOqNV9X7jvLcclAJCtlonJSRMh4XFcpEzqnhz4G5MgzLDzhxJIU/wuRlZ5FN6Wv/al
 ZSxlIIhkPUSPtK076acQjMAz28FkVqcYrhlJWF0/W8lWXMydn4ZQqAdimPxbxoeiKgMJv722Q2S
 CFer1JpgBHmf240QMl20Gfmw=
X-Envelope-To: qemu-devel@nongnu.org
Received: by smtp.migadu.com with ESMTPS id 263eb4313a7c8593;
 Thu, 31 Dec 2026 07:01:25 +0000
X-Mizu-Trace-ID: 263eb4313a7c8593
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: Bibo Mao <maobibo@loongson.cn>
Cc: Tao Cui <cuitao@kylinos.cn>, Song Gao <17746591750@163.com>,
 Xianglai Li <lixianglai@loongson.cn>, SignKirigami <prcups@krgm.moe>,
 Hengyu Yu <yuhengyu25@mails.ucas.ac.cn>, qemu-devel@nongnu.org
Subject: Re: [PATCH 2/5] target/loongarch: Add get_sys() helper
Date: Thu, 31 Dec 2026 15:01:10 +0800
Message-ID: <20261231070112.1338171-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230063824.3058159-3-maobibo@loongson.cn>
References: <20261230063824.3058159-1-maobibo@loongson.cn>
 <20261230063824.3058159-3-maobibo@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:41d0:203:375::40;
 envelope-from=cui.tao@linux.dev; helo=out-64.mta1.migadu.com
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

> -    CPUSysState *sys = env_sys(env);
> +    CPUSysState *sys = get_sys(env, VM_LEVEL0);

This ensures that the host state is initialized even if the CPU
is reset while running at VM_LEVEL1.

However, env->vm_level itself is not cleared by the memset() in
loongarch_cpu_reset_hold(), as it is located after end_reset_fields
in CPULoongArchState.

If a reset occurs at VM_LEVEL1, sys_states[0] gets initialized,
but subsequent env_sys(env) calls would still select sys_states[1].

Should we also reset env->vm_level to VM_LEVEL0 here, e.g. by
calling set_sys(env, VM_LEVEL0) after the memset()?

Thanks,
Tao

