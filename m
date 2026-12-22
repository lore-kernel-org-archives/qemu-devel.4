Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02873606A33A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=DTcP9uW7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg61e-00028l-CC; Tue, 22 Dec 2026 14:59:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xg61c-00028O-Ii
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 14:59:56 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xg61W-0002x8-35
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 14:59:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=QEi35M2JVmYkELzkIBjpaSBtGgcjhLuNUj5loja0piA=; b=DTcP9uW7D3n3rOwjWq3xQN8/Px
 Ty876gJvnLx66VVPrnBa4ymmAMWEIGryWvW2i03JzqMf/rhL0mbTcaD/aIEPxSxwFUebNSghZ6T6R
 LZKF1vSSupeUs+lQzP9K609+N/7ZUPynlr4eVdY4bLVziXNy8Aai2KfyloZqJF5E/paGmqIIobmu0
 ecSbqe52JGyKqasrElK/Ltu8tz4TQW+W9/066RLGHM77QoAthFGt8SWCe+2rm2YTX9Ko2M9kb12CQ
 tTzJsAlnKzbK8gy+YWUhboehnV+uwBsm2IRzzdOS5D9cFyixgq9KFjqZw2D4ssqjSp7E+Ot+0ws0m
 Z+TdzEFu71mwLYNjXDirvPeUOd4dtX28p4tlrppNrIY17rbBdDdJvGsqxkJNhmarWbHCN5PkHoq4P
 FCCLXuOsdME1ylLaBnTbnp4dfJgzk8Jp8aAz6OCIUGA1YSIE5kw+qIg38O8F7ntpiJZ5x22GrQ31l
 cZtC5wlaaDvfebxSaZdQbwVjgC7IGqshmJUdO8T/BO7ZkSmaguOPEjx14VCc4yH3T0PSBpqe2oxCt
 u4XUCc/g47ctxb9njlA6QNDxILwRe3Xq1cBnn+6rBMmCC6x9nnM2D5AoP7EifAp89Lkg47ElK9ZTp
 nU8vTBeAoCurzwvLiUaRpuYRIEN0hr/hqdwuwmAbg=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Greg Kurz <groug@kaod.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?B?TWFyYy1BbmRyw4PCqQ==?= Lureau <marcandre.lureau@redhat.com>,
 Christian Schoenebeck <qemu_oss@crudebyte.com>
Subject: Re: [PATCH v2] tests/unit/forktest: disable core dumps for expected
 aborts
Date: Tue, 22 Dec 2026 20:59:43 +0100
Message-ID: <2861822.mvXUDI8C0e@weasel>
In-Reply-To: <E1xfiyN-00000000VEb-1Vdp@kylie.crudebyte.com>
References: <E1xfiyN-00000000VEb-1Vdp@kylie.crudebyte.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monday, 21 December 2026 20:17:52 CET Christian Schoenebeck wrote:
> The test-9p-internals test suite is expecting certain individual tests to
> abort() the running (sub)process. So process abortion is the sane result.
> 
> Therefore disable core dumps specifically for those subprocesses running
> those tests expected to abort(), to prevent them from spilling the
> test directory with useless core dumps.
> 
> Core dumps are not disabled for tests that are not expected to abort. So
> these would still rightfully generate core dumps.
> 
> To actually disable the core dumps:
> 
>   - Linux: call prctl(PR_SET_DUMPABLE, 0)
> 
>   - other POSIX systems: call setrlimit(RLIMIT_CORE, ...) to set it to 0
> 
> This distinguishment addresses a quirk with the Linux kernel. The latter
> supports setting RLIMIT_CORE as well, however by setting it to zero it
> would cause the Linux kernel to ignore this setting if core dumps are
> piped (i.e. if /proc/sys/kernel/core_pattern contains a pipe command).
> 
> An alternative would be setting RLIMIT_CORE to one, which would disable
> core dumps also with piped dumps, however that would still cause them to
> generate messages in dmesg on Linux.
> 
> One downside of prctl(PR_SET_DUMPABLE, 0): it also disallows attaching
> to the running process for debugging purposes. Already attached ones
> should not be affected though, so we should be fine.
> 
> And prctl() is a Linux-specific API. So we can't use it on other systems,
> therefore the used fallback to setrlimit(RLIMIT_CORE, ...).
> 
> Fixes: 02ef1ea11190 ("tests/unit: add test-9p-internals.c")
> Reported-by: Fabiano Rosas <farosas@suse.de>
> Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
> ---
>  v2: use prctl(PR_SET_DUMPABLE, 0) on Linux
> ---
>  meson.build           |  2 ++
>  tests/unit/forktest.h | 25 +++++++++++++++++++++++++
>  2 files changed, 27 insertions(+)

Queued on 9p.next:
https://github.com/cschoenebeck/qemu/commits/9p.next

Thanks!

/Christian



