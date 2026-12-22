Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45242606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 09:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=HwavUHM9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfwag-00034u-73; Tue, 22 Dec 2026 04:55:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xfwaW-00033S-4F
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 04:55:20 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xfwaN-00088n-82
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 04:55:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=ZK4cfz/m4PtLYKTGbjcbivk6rRoGDG3b+DyI13amjM4=; b=HwavUHM9NouhnRsjhaOqHNS6NJ
 buAP+/5+0f/2AaHYiWT8G9qEpa8cgv+lJ7O2s9FQfBm5pzJuMWL38htcby92mgYBznDACvvj5tYCY
 VYoXgnyUdTq99KGAmTcf2ZeWV96Le3e7W8J/SuPoM1e9fz4q017EgkJVvVVspzBBmMTgmi8itZ10e
 BKwvqzcqMckf4eDW3qIVCQZLm3qDhBjhgcwt/IQjJl3QD3rTCSr73YGuNA1ZAF0wHn1d75cf2/xlH
 KbXKP8K8l7Timhc/GT3XxgVuTQ3odyNse4hmugOLd/ja4eWfIsXHFLmHuUtk+SKmAAkMAVGRtOgje
 BYTa8bfhSmNGdHFzI7C49jGybF69FR6rwQV1xtTL6LhJ7gqkm4iCxiSGguC9cjmXqPj2dWJK9T7a+
 vNtBMQ0b4CUvM0PpnJJDDdSV9uPUHjW2U9d098cyVpbHsgF1IUDBC0zgTy4KhVeR10YPuIHK9eLM+
 /ia5wYH5k1Hqg/2+8KPyWRYGqCBDXU3432LvJpVgrD2cvnCj3/1mNbJnTnsO6+JqpVuPgHvf7KQIO
 PgM06/SGQmbtLspgsOVl6thligNY7gHWNmJsfhrBIFkoPWvwa9GsSUXSvd8eBf9muU6Ocsi+P18T6
 2PiV6v0D9j/Symi9Oicx76Y3UDJAUPFh1C75VZVRs=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: Re: [PATCH 1/1] tests/unit: exclude test-9p-internals from
 --disable-system builds
Date: Tue, 22 Dec 2026 10:55:07 +0100
Message-ID: <2861624.mvXUDI8C0e@weasel>
In-Reply-To: <4e5ffaf7-efa1-406d-9c1b-a40acb913dc1@linaro.org>
References: <E1xebYb-000000007rg-3yHd@kylie.crudebyte.com>
 <4e5ffaf7-efa1-406d-9c1b-a40acb913dc1@linaro.org>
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

On Tuesday, 22 December 2026 00:27:31 CET Richard Henderson wrote:
> On 12/19/26 04:10, Christian Schoenebeck wrote:
> > Only build test-9p-internals if system targets were enabled, which fixes
> > 
> > the following compiler error:
> >    Compiling C object tests/unit/test-9p-internals.p/.._.._hw_9pfs_9p.c.o
> >    ...
> >    In file included from ../hw/9pfs/9p.c:35:
> >    ../hw/9pfs/trace.h:1:10: fatal error: trace/trace-hw_9pfs.h: No such
> >    file or directory>    
> >        1 | #include "trace/trace-hw_9pfs.h"
> >        
> >          |          ^~~~~~~~~~~~~~~~~~~~~~~
> > 
> > test-9p-internals are testing specific 9p server-internal functions by
> > calling them directly, and therefore this test suite compiles 9p server's
> > hw/9pfs source files on its own. Those 9p server source files include the
> > auto generated trace/trace-hw_9pfs.h header though, which is not auto
> > generated by this test suite target; only by the 9pfs server target, and
> > the latter only happens for system builds (have_system).
> > 
> > So let's just disable these 9p unit tests for --disable-system builds,
> > which is consistent with how it is already done for other unit tests.
> > 
> > This fixes the following 'build-tools-and-docs-debian' CI job error:
> > https://gitlab.com/qemu-project/qemu/-/jobs/19106408934#L1624
> > 
> > Fixes: 02ef1ea11190 ("tests/unit: add test-9p-internals.c")
> > Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
> > ---
> > 
> >   tests/unit/meson.build | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> Applied directly to master.
> 
> r~

Great, thanks!

/Christian



